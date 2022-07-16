From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook: 0.4.18 -> 0.4.20
Date: Sat, 16 Jul 2022 01:06:05 +0000
Message-ID: <181644.c1186044900@nixpkgs.nixlore.dev>
In-Reply-To: <181644@nixpkgs.nixlore.dev>
References: <181644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181644#issuecomment-1186044900
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 181644` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build:

- crystal2nix

  85 packages built:

- appvm
- bundix
- cabal2nix
- cached-nix-shell
- cachix
- colmena
- comma
- common-updater-scripts
- crate2nix
- dep2nix
- dydisnix
- fusionInventory
- gnome.gnome-packagekit
- gnome.gnome-software
- simple-scan (gnome.simple-scan)
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hci
- hercules-ci-agent
- hydra_unstable
- libnixxml
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.packagekit-qt (libsForQt515.packagekit-qt ,plasma5Packages.packagekit-qt)
- libsForQt512.packagekit-qt
- libsForQt514.packagekit-qt
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- mdbook
- nix (nixVersions.nix_2_10 ,nixVersions.stable ,nixVersions.unstable)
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
- nixVersions.nix_2_8
- nixVersions.nix_2_9
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-review
- node2nix
- npins
- nuget-to-nix
- nvfetcher
- packagekit
- pantheon.appcenter
- pantheon.elementary-onboarding
- prefetch-yarn-deps
- python310Packages.nix-kernel
- python39Packages.nix-kernel
- rnix-lsp
- system-config-printer
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- update-nix-fetchgit
- vgo2nix
- vulnix
- wp4nix
- yarn2nix

crystal2nix failure seems unrelated. (impure path in link)
