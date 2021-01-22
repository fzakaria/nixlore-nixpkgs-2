From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hardening default for pkgsMusl to reenable -pie
Date: Fri, 22 Jan 2021 12:03:09 +0000
Message-ID: <101606.c765352216@nixpkgs.nixlore.dev>
In-Reply-To: <101606@nixpkgs.nixlore.dev>
References: <101606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101606#issuecomment-765352216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 101606` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- nix-exec

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  9 packages failed to build and are new build failures:

- haskellPackages.hercules-ci-agent: log https://termbin.com/ka4m <https://termbin.com/ka4m>
- hercules-ci-agent: log https://termbin.com/9tw3 <https://termbin.com/9tw3>
- python37Packages.nassl: log https://termbin.com/9b4z <https://termbin.com/9b4z>
- python37Packages.sslyze: log was empty
- python38Packages.nassl: log https://termbin.com/plmj <https://termbin.com/plmj>
- sslyze: log was empty
- (python38Packages.sslyze): log was empty
- python39Packages.nassl: log https://termbin.com/oa5u <https://termbin.com/oa5u>
- python39Packages.sslyze: log was empty

59 packages built:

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
- dydisnix
- fusionInventory
- go2nix
- haskellPackages.cachix
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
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
- nixFlakes (nixUnstable)
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- nixui
- pkgsMusl.stdenv
- pkgsStatic.stdenv
- python37Packages.nix-kernel
- python37Packages.nixpkgs
- python37Packages.pythonix
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- update-nix-fetchgit
- vgo2nix
- vulnix
