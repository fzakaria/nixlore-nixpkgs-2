From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/make-derivation: move hostSuffix before the version
Date: Mon, 26 Apr 2021 19:11:52 +0000
Message-ID: <120762.c827079527@nixpkgs.nixlore.dev>
In-Reply-To: <120762@nixpkgs.nixlore.dev>
References: <120762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120762#issuecomment-827079527
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120762` at 278c298a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- nix-exec
- nixui

  6 packages failed to build:

- dydisnix <https://gist.github.com/7cf7c749a7fbef63809c126ce00848d4>
- libnixxml <https://gist.github.com/45a9969936a879f9d6f76aea67d00f42>
- python38Packages.nassl <https://gist.github.com/4ff5989572e5a737900b40a382280a50>
- sslyze <https://gist.github.com/56f98fb7ea9d81530d3c64208b7605e5> (python38Packages.sslyze)
- python39Packages.nassl <https://gist.github.com/ccb108e8fcbe49730f69f82f5831ee67>
- python39Packages.sslyze <https://gist.github.com/8ae381359d15b5cbf9f4c9453a39832c>

  13 packages skipped due to time constraints:

- crate2nix
- haskellPackages.hercules-ci-agent
- hercules-ci-agent
- hydra-unstable
- nix-index
- nixStatic
- simavr
- tinygo
- ubootNanoPCT4
- ubootPine64
- ...

  59 packages built successfully:

- armTrustedFirmwareAllwinner
- armTrustedFirmwareQemu
- armTrustedFirmwareRK3328
- armTrustedFirmwareRK3399
- armTrustedFirmwareS905
- bundix
- busybox-sandbox-shell
- cabal2nix
- cachix
- dep2nix
- disnix
- disnixos
- fusionInventory
- gnuk
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-pin
- nix-plugins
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
- nixos-shell
- nixpkgs-review
- pkgsStatic.stdenv
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- ubootBananaPim64
- ubootOdroidC2
- ubootOrangePiZeroPlus2H5
- ubootPine64LTS
- ubootPinebookPro
- ubootROCPCRK3399
- ubootRockPi4
- ubootSopine
- update-nix-fetchgit
- vgo2nix
- vulnix

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120762` at 278c298a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- betaflight
- inav
- nix-exec

  6 packages failed to build:

- dydisnix <https://gist.github.com/b5405414fc26c009c80a5c24237d2d6f>
- libnixxml <https://gist.github.com/6603741ce735ee7097fa2b9792d53010>
- python38Packages.nassl <https://gist.github.com/090f38de777d07375e330de2c42667fe>
- sslyze <https://gist.github.com/994f0cee388555d7ab392bada8a253bd> (python38Packages.sslyze)
- python39Packages.nassl <https://gist.github.com/269d36a0283a64a51b3d3ed828c42976>
- python39Packages.sslyze <https://gist.github.com/6ff41939bad9c9bfc6dd91547729e63f>

  18 packages skipped due to time constraints:

- lutris
- lutris-free
- lutris-unwrapped
- nixStatic
- pipelight
- playonlinux
- simavr
- tinygo
- wine (winePackages.full)
- wine-staging
- ...

  61 packages built successfully:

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
- disnix
- disnixos
- fusee-launcher
- fusionInventory
- gnuk
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- hydra-unstable
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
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
- pkgsStatic.stdenv
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- update-nix-fetchgit
- vgo2nix
- vulnix

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
