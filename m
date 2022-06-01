From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.8.0 -> 2.9.0
Date: Wed, 01 Jun 2022 15:07:08 +0000
Message-ID: <175541.c1143730619@nixpkgs.nixlore.dev>
In-Reply-To: <175541@nixpkgs.nixlore.dev>
References: <175541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175541#issuecomment-1143730619
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled sandboxing and tried again, this looks better:

Result of `nixpkgs-review pr 175541` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- crystal2nix

  3 packages failed to build:

- nix-plugins
- nix-serve
- nix-simple-deploy

  48 packages built:

- bundix
- cabal2nix
- colmena
- comma
- common-updater-scripts
- crate2nix
- dep2nix
- dydisnix
- go2nix
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixStatic)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-eval-jobs
- nix-index
- nix-pin
- nix-prefetch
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
- nixVersions.nix_2_8
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- node2nix
- npins
- nuget-to-nix
- nvfetcher
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python39Packages.nix-kernel
- terranix
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix
