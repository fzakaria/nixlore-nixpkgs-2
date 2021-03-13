From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: propagate Security framework
Date: Sat, 13 Mar 2021 13:04:56 +0000
Message-ID: <116099.c798343285@nixpkgs.nixlore.dev>
In-Reply-To: <116099@nixpkgs.nixlore.dev>
References: <116099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116099#issuecomment-798343285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116099` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- fusionInventory
- nix-exec
- nixui

  4 packages failed to build and already failed to build on hydra master:

- crystal2nix: log was empty
- haskellPackages.update-nix-fetchgit: log was empty
- libnixxml: log was empty
- update-nix-fetchgit: log was empty

46 packages built:

- aws-c-cal
- aws-c-event-stream
- aws-c-io
- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- crate2nix
- dep2nix
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- hercules-ci-agent
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-index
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
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- vgo2nix
- vulnix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

aws-c-cal:

warning: EvalError
Cannot evaluate attribute ‘aws-c-cal’ in ‘/nix/store/cv4bck02r0ffzxk3msmxdrvjiw40s442-nixpkgs’.
