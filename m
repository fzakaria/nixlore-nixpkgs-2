From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 19 Mar 2021 13:34:28 +0000
Message-ID: <116826.c802836752@nixpkgs.nixlore.dev>
In-Reply-To: <116826@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#issuecomment-802836752
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still running nixpkgs-review but I got 1 build failure of a reverse dependency so far, will update with the full results when it's done & try to fix it later.

Edit: Result of `nixpkgs-review pr 116826` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- blackmagic
- qlcplus

  62 packages built:

- arachne-pnr
- audacious (audaciousQt5)
- avrdude
- avrdudess
- cadence
- collectd
- collectd-data
- dvdstyler
- fbida
- fgallery
- flashrom
- fujprog
- geeqie
- gjay
- glasgow (python38Packages.glasgow)
- icestorm
- indi-3rdparty
- indi-full
- ino
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.inputstream-adaptive
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- kstars
- libexsid
- libftdi1
- libsidplayfp
- libsigrok
- libsigrok-0-3-0
- libsigrokdecode
- lirc (python38Packages.lirc)
- nextpnr
- nextpnrWithGui
- openfpgaloader
- openocd
- opentx
- paprefs
- phd2
- pulseaudio-hsphfpd
- pulseaudio-modules-bt
- pulseaudioFull
- pulseview
- python38Packages.pylibftdi
- python39Packages.glasgow
- python39Packages.lirc
- python39Packages.pylibftdi
- qmplay2
- rosegarden
- sd-mux-ctrl
- sidplayfp
- sigrok-cli
- tinygo
- urjtag
- xineUI

qlcplus already fails on current master and blackmagic looks fixable through a simple bump.

Edit 2: Pulled in a patch for blackmagic.
