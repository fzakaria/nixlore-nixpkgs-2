From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] aws-sdk-cpp: 1.7.90 -> 1.8.113
Date: Sun, 03 Jan 2021 09:17:42 +0000
Message-ID: <107623.c753589173@nixpkgs.nixlore.dev>
In-Reply-To: <107623@nixpkgs.nixlore.dev>
References: <107623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107623#issuecomment-753589173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107623` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- nix-exec

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  6 packages failed to build and are new build failures:

- cachix: log was empty
- haskellPackages.cachix: log was empty
- haskellPackages.hercules-ci-agent: log was empty
- hercules-ci-agent: log was empty
- python37Packages.nixpkgs: log https://hastebin.com/raw/ivatahitas <https://hastebin.com/raw/ivatahitas>
- python39Packages.nixpkgs: log https://hastebin.com/raw/bayatucidi <https://hastebin.com/raw/bayatucidi>

59 packages built:

- aws-c-cal
- aws-c-common
- aws-c-event-stream
- aws-c-io
- aws-checksums
- aws-sdk-cpp
- bundix
- cabal2nix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- disnix
- disnixos
- dydisnix
- fusionInventory
- go2nix
- haskellPackages.hocker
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
- nixos-shell
- nixpkgs-review
- nixui
- python37Packages.nix-kernel
- python37Packages.pythonix
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.pythonix
- s2n
- update-nix-fetchgit
- vgo2nix
- vulnix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.nixpkgs:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

EDIT:

All known build failures which ca be ignored in this PR.
