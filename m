From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fixup sandbox dns resolution failure
Date: Thu, 09 Sep 2021 20:45:35 +0000
Message-ID: <137197.c916423865@nixpkgs.nixlore.dev>
In-Reply-To: <137197@nixpkgs.nixlore.dev>
References: <137197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137197#issuecomment-916423865
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137197` at 0dfe0346 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ovftool

  4 packages failed to build:

- hydra-unstable <https://gist.github.com/d0f17ae369443aa6cceaeb68dbce3942>
- nix-update <https://gist.github.com/ddc3249dee60075aadfd0de0fc227cf3>
- nixUnstable <https://gist.github.com/cf6f37d111c23306f5700a7e4784c447>
- nixpkgs-review <https://gist.github.com/11abec7a0e39f6e7f123a341945797c5>

  1 package skipped due to time constraints:

- tests.trivial

  60 packages built successfully:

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
- haskellPackages.update-nix-fetchgit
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
- nix-simple-deploy
- nix-template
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
- update-nix-fetchgit
- vgo2nix
- vulnix

  4 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/tools/package-management/nix/default.nix:211:15:
```
    |
211 |         url = https://github.com/hercules-ci/nix/raw/5c58d84a76d96f269e3ff1e72c9c9ba5f68576af/boehmgc-coroutine-sp-fallback.diff;
    |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:74:17:
```
   |
74 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:234:7:
```
    |
234 |       (fetchpatch {
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:258:7:
```
    |
258 |       (fetchpatch {
    |       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137197` at 0dfe0346 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- nixui
- ovftool

  3 packages failed to build:

- nix-update <https://gist.github.com/a88dcaab0691eef893cef04a1c6d4777>
- nixUnstable <https://gist.github.com/d1d4a2613d742b0f6731e9a126d4e6f2>
- nixpkgs-review <https://gist.github.com/1244d84918d5e778a0934007fc67a83f>

  6 packages skipped due to time constraints:

- crate2nix
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- nix-du
- nix-index
- nixos-install-tools

  48 packages built successfully:

- bundix
- cabal2nix
- cachix
- dep2nix
- dydisnix
- fusionInventory
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- libnixxml
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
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
- nix-update-source
- nixStatic
- nixos-generators
- nixos-option
- nixos-shell
- nvfetcher
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- update-nix-fetchgit
- vgo2nix
- vulnix

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:258:7:
```
    |
258 |       (fetchpatch {
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:234:7:
```
    |
234 |       (fetchpatch {
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/package-management/nix/default.nix:74:17:
```
   |
74 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/tools/package-management/nix/default.nix:211:15:
```
    |
211 |         url = https://github.com/hercules-ci/nix/raw/5c58d84a76d96f269e3ff1e72c9c9ba5f68576af/boehmgc-coroutine-sp-fallback.diff;
    |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
