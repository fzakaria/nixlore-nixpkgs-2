From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStable: 2.3.12 -> 2.3.14
Date: Sun, 18 Jul 2021 13:49:36 +0000
Message-ID: <130538.c882059232@nixpkgs.nixlore.dev>
In-Reply-To: <130538@nixpkgs.nixlore.dev>
References: <130538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130538#issuecomment-882059232
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130538` at d0095abc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- nixui
- ovftool

  2 packages failed to build:

- haskellPackages.update-nix-fetchgit <https://gist.github.com/999e343bdf348389e23b12f01108f539>
- update-nix-fetchgit <https://gist.github.com/e99819699c1b217718be8c320528dbf8>

  5 packages skipped due to time constraints:

- crate2nix
- nix-du
- nix-index
- nix-serve
- nixos-install-tools

  44 packages built successfully:

- bundix
- cabal2nix
- cachix
- dep2nix
- dydisnix
- fusionInventory
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- hercules-ci-agent
- libnixxml
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-pin
- nix-plugins
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-template
- nix-update
- nix-update-source
- nixStatic
- nixos-generators
- nixos-shell
- nvfetcher
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- vgo2nix
- vulnix

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130538` at d0095abc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ovftool

  2 packages failed to build:

- haskellPackages.update-nix-fetchgit <https://gist.github.com/4fa5c870095d24c72c99033d26bf482a>
- update-nix-fetchgit <https://gist.github.com/09b356fe2079fd3892bc9bad863c749e>

  1 package skipped due to time constraints:

- tests.trivial

  58 packages built successfully:

- bundix
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- hercules-ci-agent
- hubstaff
- libnixxml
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
- nix-template
- nix-update
- nix-update-source
- nixStatic
- nixos-generators
- nixos-install-tools
- nixos-option
- nixos-rebuild
- nixos-shell
- nixui
- nvfetcher
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- vgo2nix
- vulnix

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
