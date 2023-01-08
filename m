From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libconfuse: add patch for CVE-2022-40320
Date: Sun, 08 Jan 2023 16:05:31 +0000
Message-ID: <209481.r1239803534@nixpkgs.nixlore.dev>
In-Reply-To: <209481@nixpkgs.nixlore.dev>
References: <209481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209481#pullrequestreview-1239803534
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` show no new failures on x86_64 (`fwup` also fails for me on `master`), the patch looks OK and it appears to fix the POC available in the upstream issue (https://github.com/libconfuse/libconfuse/issues/163).

Result of `nixpkgs-review pr 209481` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- fwup
- pulseview

  91 packages built:

- arachne-pnr
- audacious (audaciousQt5)
- audacious-plugins
- avrdude
- avrdudess
- blackmagic
- bmon
- cadence
- cargo-embed
- collectd
- dispad
- dvdstyler
- fbida
- fgallery
- flashrom
- fujprog
- geeqie
- genimage
- gjay
- glasgow (python310Packages.glasgow)
- hollywood
- i3status
- icestorm
- inadyn
- indi-full
- jtag-remote-server
- klipper-firmware
- klipper-flash
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- kodiPackages.visualization-waveform
- kstars
- libconfuse
- libexsid
- libftdi1
- libite
- libsidplayfp
- libsigrok
- lirc (python310Packages.lirc)
- merecat
- nextpnr
- nextpnrWithGui
- ola
- openfpgaloader
- openocd
- opentx
- paprefs
- phd2
- pommed_light
- pulseaudioFull
- python310Packages.pylibftdi
- python310Packages.sigrok
- python39Packages.glasgow
- python39Packages.lirc
- python39Packages.pylibftdi
- python39Packages.sigrok
- qlcplus
- qmk
- qmplay2
- rhythmbox
- rosegarden
- scanbd
- sd-mux-ctrl
- sidplayfp
- sigrok-cli
- tilda
- tinygo
- urjtag
- xbursttools
- xine-ui

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
