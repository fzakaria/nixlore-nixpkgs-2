From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: Add a default udhcpc dispatcher script
Date: Wed, 29 Jul 2020 09:36:03 +0000
Message-ID: <92581.c665555540@nixpkgs.nixlore.dev>
In-Reply-To: <92581@nixpkgs.nixlore.dev>
References: <92581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92581#issuecomment-665555540
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 92581` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:
- tests.nixos-functions.nixos-test

- tests.nixos-functions.nixosTest-test

  7 packages failed to build:
- deepin.dde-kwin

- deepin.dde-launcher

- deepin.dde-session-ui

- deepin.startdde

- hydra-unstable

- nix-exec

- python37Packages.nixpkgs

  60 packages built:
- bundix

- busybox

- busybox-sandbox-shell

- cabal2nix

- cachix

- common-updater-scripts

- crystal2nix

- dep2nix

- disnix

- disnixos

- epson-escpr2

- fcron

- fusionInventory

- go2nix

- haskellPackages.cachix

- haskellPackages.hercules-ci-agent

- haskellPackages.nix-paths

- hercules-ci-agent

- hydra-migration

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

- nix-build-uncached

- nix-bundle

- nix-direnv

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

- pantheon.nixpkgs-github-update

- pipework

- python37Packages.pythonix

- python38Packages.nixpkgs

- python38Packages.pythonix

- vgo2nix

- vulnix

As far as I can tell, those 7 packages are also broken on master.
