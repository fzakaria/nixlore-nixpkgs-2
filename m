From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: don't disable decimal-float when cross-compiling
Date: Sat, 20 Feb 2021 07:42:34 +0000
Message-ID: <113747.c782580471@nixpkgs.nixlore.dev>
In-Reply-To: <113747@nixpkgs.nixlore.dev>
References: <113747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113747#issuecomment-782580471
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113747` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- betaflight
- inav
- nix-exec

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  9 packages failed to build:

- haskellPackages.hercules-ci-agent
- hercules-ci-agent
- python37Packages.nassl
- python37Packages.sslyze
- python38Packages.nassl
- sslyze (python38Packages.sslyze)
- python39Packages.nassl
- python39Packages.sslyze
- qmk_firmware

  76 packages built:

- armTrustedFirmwareTools
- axoloti
- bundix
- busybox-sandbox-shell
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- fusee-launcher
- fusionInventory
- gnuk
- go2nix
- haskellPackages.cachix
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hydra-unstable
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- lutris
- lutris-free
- lutris-unwrapped
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-index
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-update
- nix-update-source
- nixFlakes (nixUnstable)
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- nixui
- pipelight
- pkgsStatic.stdenv
- playonlinux
- python37Packages.nix-kernel
- python37Packages.nixpkgs
- python37Packages.pythonix
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- simavr
- tinygo
- update-nix-fetchgit
- vgo2nix
- vulnix
- wine (winePackages.full)
- wine-staging
- winePackages.base (winePackages.stable)
- winePackages.staging
- winePackages.unstable
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full
- wineWowPackages.staging
- wineWowPackages.unstable
- winetricks
