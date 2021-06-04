From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: 0.5.5 -> 0.5.11
Date: Fri, 04 Jun 2021 06:09:56 +0000
Message-ID: <124348.r675946425@nixpkgs.nixlore.dev>
In-Reply-To: <124348@nixpkgs.nixlore.dev>
References: <124348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124348#pullrequestreview-675946425
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I think the NIX_CFLAGS_COMPILE warning overrides are no longer needed.

Result of `nixpkgs-review pr 124348` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- crystal2nix
- fusionInventory
- nix-exec
- nixui

  4 packages failed to build:

- libnixxml
- nix-du
- nixStatic
- vulnix

  49 packages built:

- aws-c-cal
- aws-c-common
- aws-c-event-stream
- aws-c-io
- aws-checksums
- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- crate2nix
- dep2nix
- dydisnix
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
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

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
