From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-c-common: 0.4.64 -> 0.5.2, unmark musl broken, enable tests
Date: Sat, 06 Mar 2021 04:43:26 +0000
Message-ID: <115157.c791872575@nixpkgs.nixlore.dev>
In-Reply-To: <115157@nixpkgs.nixlore.dev>
References: <115157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115157#issuecomment-791872575
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is ready. Looks like hercules-ci-agent has been failing on master since Jan 6? (cc @roberth just as a heads up)

Result of `nixpkgs-review pr 115157` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- fusionInventory
- nix-exec
- nixui

  8 packages failed to build:

- crystal2nix
- haskellPackages.hercules-ci-agent
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- libnixxml
- nix-du
- python39Packages.nix-kernel
- update-nix-fetchgit

  45 packages built:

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
- go2nix
- haskellPackages.cachix
- haskellPackages.nix-paths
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
- nixFlakes (nixUnstable)
- nixos-generators
- nixos-shell
- nixpkgs-review
- python37Packages.nix-kernel
- python37Packages.nixpkgs
- python37Packages.pythonix
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nixpkgs
- python39Packages.pythonix
- vgo2nix
- vulnix
