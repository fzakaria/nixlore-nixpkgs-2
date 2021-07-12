From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: don't fetch everything when given a hash
Date: Mon, 12 Jul 2021 20:27:49 +0000
Message-ID: <130040.c878572674@nixpkgs.nixlore.dev>
In-Reply-To: <130040@nixpkgs.nixlore.dev>
References: <130040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130040#issuecomment-878572674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130040` at 11df4119 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- haskellPackages.update-nix-fetchgit <https://gist.github.com/fbca9a8301700926d19f6bb40c054d34>
- update-nix-fetchgit <https://gist.github.com/be04786b0b60eedf5aa5bd6b795604ee>

  12 packages built successfully:

- bundix
- cabal2nix
- crate2nix
- dep2nix
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.nvfetcher
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update-source
- nvfetcher
- vgo2nix

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130040` at 11df4119 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- haskellPackages.update-nix-fetchgit <https://gist.github.com/49bc5a21b18a9f07a22e9ded878131ed>
- update-nix-fetchgit <https://gist.github.com/61aefb009d9022a996c51f1e5034ef4a>

  13 packages built successfully:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dep2nix
- go2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.nvfetcher
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update-source
- nvfetcher
- vgo2nix

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
