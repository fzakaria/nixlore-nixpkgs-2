From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.31.1 -> 1.32.0
Date: Sat, 02 Jan 2021 09:24:42 +0000
Message-ID: <104433.r560627907@nixpkgs.nixlore.dev>
In-Reply-To: <104433@nixpkgs.nixlore.dev>
References: <104433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104433#pullrequestreview-560627907
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

python37Packages.nixpkgs is broken due to python37Packages.pythonix, which builds but fails to import on non-python-3.8 (see https://github.com/NixOS/nixpkgs/pull/103151#issuecomment-723638622). I think this is ready to be merged.

Result of `nixpkgs-review pr 104433` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nix-exec

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  1 package failed to build:

- python37Packages.nixpkgs

  64 packages built:

- bundix
- busybox
- busybox-sandbox-shell
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- disnix
- disnixos
- epson-escpr2
- fcron
- fusionInventory
- go2nix
- haskellPackages.cachix
- haskellPackages.hocker
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hydra-unstable
- lazpaint
- lightdm
- lightdm-enso-os-greeter
- lightdm-mini-greeter
- lightdm-tiny-greeter
- lightdm_gtk_greeter
- lightdm_qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- molly-guard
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
- pantheon.elementary-greeter
- pipework
- python37Packages.nix-kernel
- python37Packages.pythonix
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- update-nix-fetchgit
- vgo2nix
- vulnix

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
