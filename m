From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] editline: 1.17.0 -> 1.17.1 and add patch to fix Home and End key in tmux
Date: Tue, 01 Jun 2021 17:35:29 +0000
Message-ID: <125253.c852317827@nixpkgs.nixlore.dev>
In-Reply-To: <125253@nixpkgs.nixlore.dev>
References: <125253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125253#issuecomment-852317827
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125253` at 790d9970 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nix-exec <https://gist.github.com/96ab44073567355b83a0e42f3d3179f8>

  5 packages skipped due to time constraints:

- nix-index
- nixStatic
- nixos-install-tools
- tests.trivial
- vulnix

  55 packages built successfully:

- bundix
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- editline
- fusionInventory
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- hydra-unstable
- jush
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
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
- nixUnstable
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- nixui
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- update-nix-fetchgit
- vgo2nix

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/editline/default.nix:14:5:
```
   |
14 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125253` at 790d9970 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nixui

  1 package failed to build:

- nix-exec <https://gist.github.com/50280dc71a93eda4b7d5c3cad5e79234>

  3 packages skipped due to time constraints:

- nix-index
- nixStatic
- nixos-install-tools

  49 packages built successfully:

- bundix
- cabal2nix
- cachix
- crate2nix
- dep2nix
- dydisnix
- editline
- fusionInventory
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- hydra-unstable
- jush
- libnixxml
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
- nixUnstable
- nixos-generators
- nixos-shell
- nixpkgs-review
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- update-nix-fetchgit
- vgo2nix
- vulnix

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/editline/default.nix:14:5:
```
   |
14 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
