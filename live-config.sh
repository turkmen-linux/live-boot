#!/bin/sh
if command -v useradd >/dev/null ; then
    useradd -m pingu -s /bin/bash
    usermod -p 'U6aMy0wojraho' pingu
    usermod -p 'U6aMy0wojraho' root
    for grp in audio video input tty wheel users ; do
        usermod -a -G $grp pingu 2>/dev/null
    done
    # autologin settings
    sed -i "s/agetty_options=\"/& --autologin pingu /g" /etc/conf.d/agetty
fi
# hostname settings
echo "turkish" > /etc/hostname


# language settings
mkdir -p /lib64/locale
echo "en_US.UTF-8 UTF-8" > /etc/locale.gen
echo "" >> /etc/locale.gen
locale-gen
sed -i "s/C/en_US/g" /etc/profile.d/locale.sh

# autologin
if [ -d /usr/share/lightdm/ ] ; then
    mkdir -p /usr/share/lightdm/lightdm.conf.d
    echo "[SeatDefaults]" > /usr/share/lightdm/lightdm.conf.d/50-autologin.conf
    echo "autologin-user=pingu" >> /usr/share/lightdm/lightdm.conf.d/50-autologin.conf
    echo "autologin-user-timeout=0" >> /usr/share/lightdm/lightdm.conf.d/50-autologin.conf
elif [ -d /etc/sddm.conf.d ] ; then
    echo "[Autologin]" > /etc/sddm.conf.d/autologin.conf
    echo "User=pingu" >> /etc/sddm.conf.d/autologin.conf
    echo "Session=" >> /etc/sddm.conf.d/autologin.conf
fi
# live hooks
for hook in $(ls /lib/live/ 2>/dev/null) ; do
    /bin/sh /lib/live/$hook
done

