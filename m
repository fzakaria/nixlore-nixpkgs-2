From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.7.3 -> 3.9.1
Date: Wed, 02 Dec 2020 12:51:50 +0000
Message-ID: <97266.c737211188@nixpkgs.nixlore.dev>
In-Reply-To: <97266@nixpkgs.nixlore.dev>
References: <97266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97266#issuecomment-737211188
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 97266` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- hydra-migration
- nix-exec
- python27Packages.nix-kernel
- python37Packages.qasm2image
- python38Packages.qasm2image

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  6 packages failed to build:

- fusionInventory
- python37Packages.nixpkgs
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis

  61 packages built:

- bundix
- cabal2nix
- cachix
- common-updater-scripts
- cpp-ipfs-api
- crystal2nix
- dep2nix
- disnix
- disnixos
- giada
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hocker
- haskellPackages.nix-paths
- hercules-ci-agent
- hydra-unstable
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- mtxclient
- nheko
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
- nlohmann_json
- nwg-launchers
- poedit
- python37Packages.nix-kernel
- python37Packages.pythonix
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ignis
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- sycl-info
- toxvpn
- vgo2nix
- vulnix

All failing packages seem to be failing on hydra as well, so i think this should be good to merge @SuperSandro2000.
