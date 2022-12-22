From: "Nintendo7686" <Nintendo7686@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: tuxedo-touchpad-switch
Date: Thu, 22 Dec 2022 17:13:48 +0000
Message-ID: <207293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207293
X-GitHub-Login: Nintendo7686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

This a Linux userspace driver to enable and disable the touchpads on TongFang/Uniwill laptops using a HID command. This will trigger the touchpad-disabled-LED, formerly unfunctional under linux.

Most desktop environments already have a way to disable the touchpad, but this setting never reaches the firmware of the device. This driver listens to the session D-Bus and dispatches the approprita HID call to /dev/hidraw* whenever the setting changes, closing the gap to the device itself, and enabling the built in LED.

Currently this driver was only tested and works on the GDM greeter, GNOME Shell, Budgie, and KDE Plasmashell. All other environments, including the tty-console, work as before, meaning touchpad is always enabled on the HID level.

Author: Werner Sembach [tux@tuxedocomputers.com](mailto:tux@tuxedocomputers.com)

**Metadata**

* homepage URL: https://www.tuxedocomputers.com/en/Infos/Help-Support/Help-for-my-device/TUXEDO-Book-BA-series/TUXEDO-Book-BA15/Touchpad-disabled-LED-leuchtet-nicht-auf.tuxedo
* source URL: https://github.com/tuxedocomputers/tuxedo-touchpad-switch
* license: GPL3
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207293
