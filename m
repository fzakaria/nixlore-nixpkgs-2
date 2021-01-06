From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix build on darwin
Date: Wed, 06 Jan 2021 20:27:41 +0000
Message-ID: <108574.c755643096@nixpkgs.nixlore.dev>
In-Reply-To: <108574@nixpkgs.nixlore.dev>
References: <108574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108574#issuecomment-755643096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108574` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- fusionInventory
- nix-exec
- nixui

  10 packages failed to build and are new build failures:

- crystal2nix: log was empty
- disnix: log was empty
- dydisnix: log https://hastebin.com/raw/ibebesisax <https://hastebin.com/raw/ibebesisax>
- nix-du: log https://hastebin.com/raw/qotuzawohe <https://hastebin.com/raw/qotuzawohe>
- nix-prefetch-docker: log https://hastebin.com/raw/qotuzawohe <https://hastebin.com/raw/qotuzawohe>
- nix-update: log https://hastebin.com/raw/afezeqapan <https://hastebin.com/raw/afezeqapan>
- nixFlakes: log https://hastebin.com/raw/ocawukiqig <https://hastebin.com/raw/ocawukiqig>
- (nixUnstable): log https://hastebin.com/raw/ocawukiqig <https://hastebin.com/raw/ocawukiqig>
- nixpkgs-review: log https://hastebin.com/raw/enifotihil <https://hastebin.com/raw/enifotihil>
- vulnix: log https://hastebin.com/raw/aqazesidor <https://hastebin.com/raw/aqazesidor>

45 packages built:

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
- haskellPackages.hocker
- haskellPackages.nix-paths
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- libnixxml
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-index
- nix-pin
- nix-plugins
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-update-source
- nixos-generators
- nixos-shell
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
