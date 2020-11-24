From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libconfuse: 3.2.2 -> 3.3
Date: Tue, 24 Nov 2020 15:13:22 +0000
Message-ID: <104749.c733037801@nixpkgs.nixlore.dev>
In-Reply-To: <104749@nixpkgs.nixlore.dev>
References: <104749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104749#issuecomment-733037801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104749` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  33 packages failed to build:

- audacious (audaciousQt5)
- cadence
- dvdstyler
- fbida
- fgallery
- geeqie
- gjay
- glasgow (python38Packages.glasgow)
- kodi
- kodi-gbm
- kodi-wayland
- kodiGBM
- kodiPlain (kodiPlugins.kodi)
- kodiPlainWayland
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.kodi-platform
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- lirc (python38Packages.lirc)
- nextpnr
- paprefs
- pulseaudio-hsphfpd
- pulseaudio-modules-bt
- pulseaudioFull
- python37Packages.glasgow
- python37Packages.lirc
- rosegarden
- xineUI

  37 packages built:

- arachne-pnr
- avrdude
- avrdudess
- blackmagic
- bmon
- collectd
- collectd-data
- dispad
- flashrom
- fujprog
- fwup
- genimage
- i3status
- icestorm
- inadyn
- ino
- libconfuse
- libftdi1
- libite
- libsigrok
- libsigrok-0-3-0
- libsigrokdecode
- openocd
- opentx
- pommed_light
- pulseview
- python27Packages.pylibftdi
- python37Packages.pylibftdi
- python38Packages.pylibftdi
- qlcplus
- scanbd
- sd-mux-ctrl
- sigrok-cli
- tilda
- tinygo
- urjtag
- xbursttools

Sandbox issues. Should be safe to merge.
```
  make[3]: Nothing to be done for 'install-exec-am'.                                                                                                                                           /nix/store/93mr9awnj0sb0ca48n1z4ixyyqqrfbbb-coreutils-8.32/bin/mkdir -p '/lib/systemd/system'                                                                                              /nix/store/93mr9awnj0sb0ca48n1z4ixyyqqrfbbb-coreutils-8.32/bin/mkdir: cannot create directory '/lib': Permission denied                                                                     make[3]: *** [Makefile:368: install-dist_systemdsystemunitDATA] Error 1                                                                                                                     make[3]: Leaving directory '/build/lirc-0.10.1/systemd'                                                                                                                                     make[2]: *** [Makefile:440: install-am] Error 2                                                                                                                                             make[2]: Leaving directory '/build/lirc-0.10.1/systemd'                                                                                                                                     make[1]: *** [Makefile:1047: install-recursive] Error 1                                                                                                                                     make[1]: Leaving directory '/build/lirc-0.10.1'                                                                                                                                             make: *** [Makefile:1362: install] Error 2 
```
```
builder for '/nix/store/lw0bdzyld3mf6babmg1nhyfpnysbvmp8-lirc-0.10.1.drv' failed with exit code 2; last 10 log lines:                                                                         make[3]: Nothing to be done for 'install-exec-am'.                                                                                                                                           /nix/store/93mr9awnj0sb0ca48n1z4ixyyqqrfbbb-coreutils-8.32/bin/mkdir -p '/lib/systemd/system'                                                                                              /nix/store/93mr9awnj0sb0ca48n1z4ixyyqqrfbbb-coreutils-8.32/bin/mkdir: cannot create directory '/lib': Permission denied                                                                     make[3]: *** [Makefile:368: install-dist_systemdsystemunitDATA] Error 1                                                                                                                     make[3]: Leaving directory '/build/lirc-0.10.1/systemd'                                                                                                                                     make[2]: *** [Makefile:440: install-am] Error 2                                                                                                                                             make[2]: Leaving directory '/build/lirc-0.10.1/systemd'                                                                                                                                     make[1]: *** [Makefile:1047: install-recursive] Error 1                                                                                                                                     make[1]: Leaving directory '/build/lirc-0.10.1'                                                                                                                                             make: *** [Makefile:1362: install] Error 2                                                                                                                                                building of '/nix/store/8ij5ayyf6cc3w0adihqf7k8x84pjfkg8-nextpnr-2020.11.10.drv' timed out after 600 seconds of silence
```
