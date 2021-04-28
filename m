From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libconfig: fix static windows build
Date: Wed, 28 Apr 2021 05:34:09 +0000
Message-ID: <120973.c828157053@nixpkgs.nixlore.dev>
In-Reply-To: <120973@nixpkgs.nixlore.dev>
References: <120973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120973#issuecomment-828157053
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120973` at a204e5fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- giada
- pulseeffects-legacy
- pulseeffects-pw
- sonic-pi

  4 packages skipped due to time constraints:

- audiality2
- koboredux
- koboredux-free
- lsp-plugins

  45 packages built successfully:

- ahoviewer
- aj-snapshot
- carla
- clight
- faust2jack
- faust2jaqt
- ffado (libffado)
- jack1
- jack2
- jackmix_jack1
- libconfig
- libguestfs
- libtoxcore (libtoxcore_0_2)
- libtoxcore-new
- libtoxcore_0_1
- odp-dpdk (linuxPackages.odp-dpdk)
- littlegptracker
- ltc-tools
- luppp
- lxqt.compton-conf
- mar1d
- neocomp
- nntp-proxy
- octavePackages.audio
- picom
- python38Packages.guestfs
- python39Packages.guestfs
- qradiolink
- qtox
- ratox
- shairport-sync
- shotcut
- soundtracker
- sslh
- tetraproc
- toxic
- toxprpl
- toxvpn
- umurmur
- utox
- vagrant
- webcamoid
- xob
- yabar
- yabar-unstable

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libconfig/default.nix:34:5:
```
   |
34 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 120973` at a204e5fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- fileshelter
- ofp
- webbrowser

  14 packages skipped due to time constraints:

- carla
- koboredux
- koboredux-free
- odp-dpdk (linuxPackages.odp-dpdk)
- magnetophonDSP.CompBus
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- pulseeffects-legacy
- pulseeffects-pw
- qtox
- ...

  53 packages built successfully:

- ahoviewer
- aj-snapshot
- audiality2
- clight
- faust2jack
- faust2jaqt
- ffado (libffado)
- giada
- jack1
- jack2
- jackmix_jack1
- libconfig
- libguestfs
- libtoxcore (libtoxcore_0_2)
- libtoxcore-new
- libtoxcore_0_1
- littlegptracker
- lsp-plugins
- ltc-tools
- luppp
- lxqt.compton-conf
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mar1d
- mooSpace
- neocomp
- nntp-proxy
- octavePackages.audio
- picom
- python38Packages.guestfs
- python39Packages.guestfs
- qradiolink
- ratox
- shairport-sync
- soundtracker
- sslh
- tambura
- tetraproc
- toxic
- toxprpl
- toxvpn
- tuxguitar
- umurmur
- utox
- vagrant
- xob
- yabar
- yabar-unstable

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libconfig/default.nix:34:5:
```
   |
34 |     license = licenses.lgpl3;
   |     ^
```
