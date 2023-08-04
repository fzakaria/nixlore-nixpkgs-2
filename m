From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mbedtls: 3.4.0 -> 3.4.1, mbedtls_2: 2.28.3 -> 2.28.4
Date: Fri, 04 Aug 2023 05:33:24 +0000
Message-ID: <247072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247072
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/Mbed-TLS/mbedtls/blob/v3.4.1/ChangeLog

https://github.com/Mbed-TLS/mbedtls/blob/v2.28.4/ChangeLog

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-hyperion

  1 package failed to build:

- obs-studio-plugins.obs-ndi

  190 packages built:

- bctoolbox
- belcard
- belle-sip
- belr
- bzrtp
- dillo
- dillong
- dislocker
- dolphin-emu
- dolphin-emu-primehack
- gauche
- gaucheBootstrap
- hashlink
- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- hiawatha
- hyperion-ng
- imhex
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- liblinphone
- libosmoabis
- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-snes
- libretro.beetle-supafaust
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.blastem
- libretro.bluemsx
- libretro.bsnes
- libretro.bsnes-hd
- libretro.bsnes-mercury
- libretro.bsnes-mercury-balanced
- libretro.bsnes-mercury-performance
- libretro.citra
- libretro.desmume
- libretro.desmume2015
- libretro.dolphin
- libretro.dosbox
- libretro.dosbox-pure
- libretro.eightyone
- libretro.fbalpha2012
- libretro.fbneo
- libretro.fceumm
- libretro.flycast
- libretro.fmsx
- libretro.freeintv
- libretro.fuse
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.melonds
- libretro.mesen
- libretro.mesen-s
- libretro.meteor
- libretro.mgba
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.nxengine
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx-rearmed
- libretro.pcsx2
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.prboom
- libretro.prosystem
- libretro.puae
- libretro.quicknes
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2005-plus
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.swanstation
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.tic80
- libretro.twenty-fortyeight
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.virtualjaguar
- libretro.yabause
- librist
- libubox-mbedtls
- lime
- linphone
- lutris
- lutris-free
- mbedtls
- mbedtls_2
- mediastreamer
- mediastreamer-openh264
- msilbc
- nanomq
- neko
- nng
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-rgb-levels-filter
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- openrgb
- openrgb-with-all-plugins
- ortp
- osmo-bsc
- osmo-bts
- osmo-hlr
- osmo-hnbgw
- osmo-hnodeb
- osmo-mgw
- osmo-msc
- osmo-sgsn
- retroarch
- retroarchBare
- retroarchFull
- shadowsocks-libev
- srsran
- trx
- ustream-ssl-mbedtls
- yojimbo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247072
base-commit: c5b5fad9134ed3b523a0e28d5ee554af8de9d3af
