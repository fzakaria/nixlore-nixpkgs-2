From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: 0.5.5 -> 0.5.11
Date: Sat, 05 Jun 2021 19:36:25 +0000
Message-ID: <125716.c855285880@nixpkgs.nixlore.dev>
In-Reply-To: <125716@nixpkgs.nixlore.dev>
References: <125716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125716#issuecomment-855285880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 125716` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- nix-exec
- ovftool

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.trivial

  1 package failed to build and are new build failure:

- nixos-install-tools: log was empty

62 packages built:

- aws-c-cal
- aws-c-common
- aws-c-event-stream
- aws-c-io
- aws-checksums
- aws-sdk-cpp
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
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- hydra-unstable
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
- nix-update
- nix-update-source
- nixUnstable
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

aws-c-cal:

When evaluating attribute ‘aws-c-cal’:
warning: EvalError
Cannot evaluate attribute ‘aws-c-cal’ in ‘/nix/store/4hsy3v5dmmzya8724fvx0p3fl07mzwzx-nixpkgs’.

----

nixos-install-tools build manually
