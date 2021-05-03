From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mercurial: 5.6 -> 5.8, oxidize
Date: Mon, 03 May 2021 19:49:00 +0000
Message-ID: <121611.c831491892@nixpkgs.nixlore.dev>
In-Reply-To: <121611@nixpkgs.nixlore.dev>
References: <121611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121611#issuecomment-831491892
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121611` at 53ddf53f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- haskell-language-server <https://gist.github.com/70706bf109283b70331935ba03ad0860>
- haskellPackages.ghcide <https://gist.github.com/fe4231d59ffb37184d31c5323028c1f2>
- haskellPackages.haskell-language-server <https://gist.github.com/85dc899f7742fa77d722ada436668c1f>
- haskellPackages.hls-class-plugin <https://gist.github.com/c96a2c35eda4ac8c87b2592c50dda9b5>
- haskellPackages.hls-eval-plugin <https://gist.github.com/d5c2681cec8a729a1f54c5afa3530658>
- haskellPackages.hls-explicit-imports-plugin <https://gist.github.com/916ca8141fefd371bd0197ccaee7fe3d>
- haskellPackages.hls-haddock-comments-plugin <https://gist.github.com/3dc2baae1e566c225d6a6737c6d4a300>
- haskellPackages.hls-hlint-plugin <https://gist.github.com/447376275084b87a671c0a6e77041c58>
- haskellPackages.hls-retrie-plugin <https://gist.github.com/c4519a2a49ab06cdee80e6c5ce38f963>
- haskellPackages.hls-splice-plugin <https://gist.github.com/59dccc7b6663ad8ba1c07263d4fe93a5>
- haskellPackages.hls-tactics-plugin <https://gist.github.com/46130951d92d5ea78df575e990b450c8>
- haskellPackages.retrie <https://gist.github.com/3189a6dfd81caeb82d3246acb21b1a5f>
- tortoisehg <https://gist.github.com/dab4129ee9088c2caa1f688de78552e3>

  25 packages built successfully:

- bumpver
- cabal2nix
- dep2nix
- devpi-client
- dune-release
- git-cinnabar
- git-remote-hg
- hound
- hydra-unstable
- mbed-cli
- mercurial (python38Packages.mercurial)
- mercurialFull
- nbstripout
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-update-source
- patroni
- powerline (python38Packages.powerline)
- python38Packages.hglib
- ydiff (python38Packages.ydiff)
- python39Packages.hglib
- python39Packages.mercurial
- python39Packages.powerline
- python39Packages.ydiff
- sourcehut.hgsrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121611` at 53ddf53f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- haskell-language-server <https://gist.github.com/d20ff590ac045570bfe556f12acc6d34>
- haskellPackages.ghcide <https://gist.github.com/e0bc198bb0812c6f5a258de4b7cdad1a>
- haskellPackages.haskell-language-server <https://gist.github.com/ca7c96f77b9a873e76a6eaa171516ae5>
- haskellPackages.hls-class-plugin <https://gist.github.com/45345fe05ed18867e81c2edf10799dc2>
- haskellPackages.hls-eval-plugin <https://gist.github.com/09d7ba43d1e0caa8473b87093f04bd55>
- haskellPackages.hls-explicit-imports-plugin <https://gist.github.com/4a1c20ccfe47921c7f9fce6ce1298048>
- haskellPackages.hls-haddock-comments-plugin <https://gist.github.com/451ed450d40e1776eb2754a71abbb7f9>
- haskellPackages.hls-hlint-plugin <https://gist.github.com/af4742cc788cd7c2e6ec20f914b828f6>
- haskellPackages.hls-retrie-plugin <https://gist.github.com/12e43fb88dacd2d33240fc8fdd9fd698>
- haskellPackages.hls-splice-plugin <https://gist.github.com/2f759090c2477f31fb758ee506d0cec6>
- haskellPackages.hls-tactics-plugin <https://gist.github.com/0c5cc25af670d14c10e8813433e6f2d3>
- haskellPackages.retrie <https://gist.github.com/fd360857a243d9d82dde55f9e2b8c30f>
- tortoisehg <https://gist.github.com/51967a522c4e20be0ffcc8795b4de49d>

  25 packages built successfully:

- bumpver
- cabal2nix
- dep2nix
- devpi-client
- dune-release
- git-cinnabar
- git-remote-hg
- hound
- hydra-unstable
- mbed-cli
- mercurial (python38Packages.mercurial)
- mercurialFull
- nbstripout
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-update-source
- patroni
- powerline (python38Packages.powerline)
- python38Packages.hglib
- ydiff (python38Packages.ydiff)
- python39Packages.hglib
- python39Packages.mercurial
- python39Packages.powerline
- python39Packages.ydiff
- sourcehut.hgsrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
