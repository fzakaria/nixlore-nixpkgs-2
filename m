From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: fix CVE-2022-28391
Date: Tue, 05 Apr 2022 17:02:27 +0000
Message-ID: <167367.c1089045504@nixpkgs.nixlore.dev>
In-Reply-To: <167367@nixpkgs.nixlore.dev>
References: <167367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167367#issuecomment-1089045504
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that the `nslookup` applet still works, not sure I need to set up a record to test the scenario.

Builds are looking fine.

Result of `nixpkgs-review pr 167367` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  1 package blacklisted:

- nixos-install-tools

  1 package failed to build:

- hydra-unstable

  97 packages built:

- abuild
- bootiso
- bundix
- busybox
- busybox-sandbox-shell
- cabal2nix
- cached-nix-shell
- cachix
- comma
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- epson-escpr2
- fcron
- fusionInventory
- gnome.gnome-packagekit
- gnome.gnome-software
- gnome.simple-scan
- go2nix
- hci
- hercules-ci-agent
- hip
- home-manager
- hubstaff
- lazpaint
- libnixxml
- libsForQt5.discover
- libsForQt5.packagekit-qt
- libsForQt512.packagekit-qt
- libsForQt514.packagekit-qt
- lightdm
- lightdm-enso-os-greeter
- lightdm-mini-greeter
- lightdm-tiny-greeter
- lightdm_gtk_greeter
- lightdm_qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- molly-guard
- nix
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-eval-jobs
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
- nix-update
- nix-update-source
- nixStatic
- nixVersions.nix_2_3
- nixVersions.nix_2_4
- nixVersions.nix_2_5
- nixVersions.nix_2_6
- nixVersions.unstable
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- node2nix
- nvfetcher
- packagekit
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pipework
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python310Packages.nixpkgs
- python310Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- rnix-lsp
- rocminfo
- system-config-printer
- terranix
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix
