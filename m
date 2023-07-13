From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Thu, 13 Jul 2023 07:56:51 +0000
Message-ID: <238154.c1633752094@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1633752094
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238154` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  50 packages failed to build:

- dxvk
- dxvk.bin
- dxvk.lib
- exactaudiocopy
- grapejuice
- grapejuice.dist
- klipper-firmware
- klipper-flash
- pipelight
- pkgsLLVM.stdenv
- playonlinux
- q4wine
- vkd3d
- vkd3d-proton
- winbox
- wine (winePackages.full ,winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64 (wine64Packages.full ,wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
- wine64Packages.wayland
- wine64Packages.waylandFull
- winePackages.base (winePackages.stable)
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- winePackages.wayland
- wineWow64Packages.base (wineWow64Packages.stable)
- wineWow64Packages.full (wineWow64Packages.stableFull)
- wineWow64Packages.staging
- wineWow64Packages.stagingFull
- wineWow64Packages.unstable
- wineWow64Packages.unstableFull
- wineWow64Packages.wayland
- wineWow64Packages.waylandFull
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- wineWowPackages.wayland
- wineWowPackages.waylandFull
- wineasio
- yabridge
- yabridgectl

  10 packages built:

- armTrustedFirmwareTools
- fusee-launcher
- gnuk
- klipper-genconf
- qmk
- qmk.dist
- simavr
- spike
- tests.makeBinaryWrapper
- tinygo
