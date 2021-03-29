From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: apply patch for pkg-config path
Date: Mon, 29 Mar 2021 23:37:32 +0000
Message-ID: <117986.c809795354@nixpkgs.nixlore.dev>
In-Reply-To: <117986@nixpkgs.nixlore.dev>
References: <117986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117986#issuecomment-809795354
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117986` at b2e4ab5d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- giada
- nix-exec
- nixui
- poedit

  7 packages failed to build:

- dydisnix <https://gist.github.com/333c81b9df68050367f726758c5c56ff>
- libnixxml <https://gist.github.com/b4a778016a326e021ef75c69386a3d3d>
- python39Packages.qiskit <https://gist.github.com/1b41d86a828583093dcd537046789a3f>
- python39Packages.qiskit-aer <https://gist.github.com/98bdb1431935cef9a606080cbc49f230>
- python39Packages.qiskit-aqua <https://gist.github.com/b8c3358b8ce79979a722a98571a81dfb>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/7cbf8b784e8f67047df4f0b0d45464e0>
- python39Packages.qiskit-ignis <https://gist.github.com/620bf88fceeb3ea8a0917811c1628215>

  20 packages skipped due to time constraints:

- cachix
- crate2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- hydra-unstable
- nheko
- nix-index
- openrct2
- ...

  45 packages built successfully:

- bear
- bundix
- cabal2nix
- cpp-ipfs-api
- dep2nix
- disnix
- disnixos
- fusionInventory
- go2nix
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- mtxclient
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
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
- nlohmann_json
- nwg-launchers
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- sycl-info
- toxvpn
- vgo2nix

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/nlohmann_json/default.nix:36:3:
```
   |
36 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
