From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable libgomp for musl targets
Date: Mon, 23 Aug 2021 21:52:19 +0000
Message-ID: <135360.c904158591@nixpkgs.nixlore.dev>
In-Reply-To: <135360@nixpkgs.nixlore.dev>
References: <135360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135360#issuecomment-904158591
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135360` at ccc96a4c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- nixui
- ovftool

  4 packages failed to build:

- python38Packages.nassl <https://gist.github.com/8768e90010aea0e0356b68ccb58942e8>
- python38Packages.sslyze <https://gist.github.com/bc182af589d5d0b5bd9286af75161867>
- python39Packages.nassl <https://gist.github.com/3365d95e24e1f37765cad9e64516eecc>
- sslyze <https://gist.github.com/7508b8de3373f153596289f4e3e80ad3> (python39Packages.sslyze)

  1 package skipped due to time constraints:

- nixStatic

  58 packages built successfully:

- bundix
- busybox-sandbox-shell
- cabal2nix
- cachix
- crate2nix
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
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- hydra-unstable
- libnixxml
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
- nix-simple-deploy
- nix-template
- nix-update
- nix-update-source
- nixUnstable
- nixos-generators
- nixos-install-tools
- nixos-option
- nixos-shell
- nixpkgs-review
- nvfetcher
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
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
