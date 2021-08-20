From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.9.1 -> 3.10.0
Date: Fri, 20 Aug 2021 01:40:24 +0000
Message-ID: <134801.c902365480@nixpkgs.nixlore.dev>
In-Reply-To: <134801@nixpkgs.nixlore.dev>
References: <134801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134801#issuecomment-902365480
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134801` at 93fb405a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- easyeffects
- nixui
- ovftool
- poedit

  8 packages failed to build:

- bear <https://gist.github.com/4f8da029cb6286e54398d6717809f287>
- python39Packages.qiskit <https://gist.github.com/1473f0827b5b2013cd519aec8d482a37>
- python39Packages.qiskit-aer <https://gist.github.com/3b831f2a2feeb340a712843a22b0a72f>
- python39Packages.qiskit-aqua <https://gist.github.com/61cdcb7ae2c69d9f72c666fd6fe783ff>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/eeeb7b552489f811709059ac20d59fef>
- python39Packages.qiskit-ignis <https://gist.github.com/8891000c17b7d882c952bc41a7c228f7>
- yuzu-ea <https://gist.github.com/d0383f3c0089ea219eafa3ec47d6de6f>
- yuzu-mainline <https://gist.github.com/ed18ebe1f5e513943b9ff03b76c6f343>

  21 packages skipped due to time constraints:

- crate2nix
- hepmc3
- hydra-unstable
- mkvtoolnix
- mkvtoolnix-cli
- nheko
- nix-du
- nix-index
- nixStatic
- nixos-install-tools
- ...

  59 packages built successfully:

- bundix
- cabal2nix
- cachix
- cpp-ipfs-api
- dep2nix
- dydisnix
- fusionInventory
- giada
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.nix-paths
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- hercules-ci-agent
- libnixxml
- mtxclient
- nix (nixStable)
- nix-bundle
- nix-direnv
- nix-doc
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
- nixUnstable
- nixos-generators
- nixos-option
- nixos-shell
- nixpkgs-review
- nlohmann_json
- nvfetcher
- nwg-launchers
- python38Packages.nix-kernel
- python38Packages.nixpkgs
- python38Packages.pythonix
- python39Packages.nix-kernel
- python39Packages.nixpkgs
- python39Packages.pythonix
- rtorrent-jesec
- sycl-info
- toxvpn
- update-nix-fetchgit
- vgo2nix
- vulnix

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/nlohmann_json/default.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
