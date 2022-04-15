From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: fix build on aarch64-darwin + update
Date: Fri, 15 Apr 2022 18:04:08 +0000
Message-ID: <168586.c1100267315@nixpkgs.nixlore.dev>
In-Reply-To: <168586@nixpkgs.nixlore.dev>
References: <168586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168586#issuecomment-1100267315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 168586` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- libsForQt512.plasma-vault
- libsForQt514.plasma-vault
- lizardfs
- nrfutil
- python310Packages.tiledb
- python39Packages.tiledb

  5 packages failed to build and already failed to build on hydra master:

- irods: log was empty
- irods-icommands: log was empty
- python310Packages.qiskit-finance: plain log <https://termbin.com/hcxm>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/3a9e9c073cafde031440383def3f2633/raw/index.html>
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-finance: plain log <https://termbin.com/83j8>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/fc0e48ae7a894467e6f5956e5e0b488b/raw/index.html>

63 packages built:

- ananicy-cpp
- bear
- cherrytree
- cloudcompare
- coeurl
- cryfs
- far2l
- gerbera
- gnss-sdr
- gnuradio
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradioPackages.gnuradio (gnuradio3_9Packages.gnuradio)
- grass
- hal-hardware-analyzer
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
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
- libsForQt5.plasma-vault (libsForQt515.plasma-vault ,plasma5Packages.plasma-vault)
- micromamba
- mtxclient
- nheko
- openroad
- pc-ble-driver
- pdal
- python310Packages.qiskit-aer
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.vowpalwabbit
- python39Packages.pc-ble-driver-py
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.vowpalwabbit
- qgis
- qgis-ltr
- spdlog (spdlog_1)
- spdlog_0
- tiledb
- vowpal-wabbit
- waybar

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

kodiPackages.kodi-platform:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

libsForQt5.plasma-vault:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.
