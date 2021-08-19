From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.feedgenerator: 1.9.1 -> 1.9.2
Date: Thu, 19 Aug 2021 10:23:01 +0000
Message-ID: <134775.c901795578@nixpkgs.nixlore.dev>
In-Reply-To: <134775@nixpkgs.nixlore.dev>
References: <134775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134775#issuecomment-901795578
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134775` at dc137c8d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.pelican <https://gist.github.com/466daa157f7b6a8a8be79875917f95f7>
- python38Packages.pytomlpp <https://gist.github.com/9e12a7ad529da4047144f171945f4f14>
- python39Packages.pelican <https://gist.github.com/e2f7cb864aa809c58eac5c7b1b704755>
- python39Packages.pytomlpp <https://gist.github.com/4d8083e6beb588c50ab9ffdcfe76d0b0>

  3 packages built successfully:

- python38Packages.feedgenerator
- python39Packages.feedgenerator
- sigal

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/feedgenerator/default.nix:42:5:
```
   |
42 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134775` at dc137c8d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.pelican <https://gist.github.com/87edda08acd072fa2ec7c46c202fd70e>
- python38Packages.pytomlpp <https://gist.github.com/3b8a946b34e64cf91aaee675fcb1b67f>
- python39Packages.pelican <https://gist.github.com/126896c02d4b4e1888daf4b8a373c64f>
- python39Packages.pytomlpp <https://gist.github.com/62a443f98b21bef6e22736c9fd473f99>

  3 packages built successfully:

- python38Packages.feedgenerator
- python39Packages.feedgenerator
- sigal

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/feedgenerator/default.nix:42:5:
```
   |
42 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
