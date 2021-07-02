From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dependency-injector: 4.32.2 -> 4.34.0
Date: Fri, 02 Jul 2021 22:41:02 +0000
Message-ID: <129025.c873288973@nixpkgs.nixlore.dev>
In-Reply-To: <129025@nixpkgs.nixlore.dev>
References: <129025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129025#issuecomment-873288973
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129025` at 864f86e5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- dyndnsc <https://gist.github.com/d66ee09de1f86cae103693367f7a7e89>
- python38Packages.dependency-injector <https://gist.github.com/9e93d5cf46a0e125c48f464683e8f343>
- python38Packages.fastapi <https://gist.github.com/3b4346d117733763375c7f5cf03a0c69>
- python38Packages.json-logging <https://gist.github.com/8f26c36a442ed0fdfd5ea27371feac12>
- python38Packages.starlette <https://gist.github.com/567b0ee0325e26771a6a6395eabe98ad>
- python39Packages.dependency-injector <https://gist.github.com/41d080040b6092ed260dc584e754783f>
- python39Packages.fastapi <https://gist.github.com/8311e6d5911ccd128848677924ceee4c>
- python39Packages.json-logging <https://gist.github.com/2b07eacee40b8caf4fb8fbb63762ab28>
- python39Packages.starlette <https://gist.github.com/6c09e229f1c2029bcdb5fb35548f3147>

  2 packages built successfully:

- python38Packages.graphene
- python39Packages.graphene

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129025` at 864f86e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- dyndnsc <https://gist.github.com/94e14329316becdaf7ce092fc0ada49e>
- esphome <https://gist.github.com/44be7f00ad4f1330f7e1dfdcae500f3f>
- platformio <https://gist.github.com/b11ba6e96508d3b5b5e97a8fe9f351ed>
- python38Packages.dependency-injector <https://gist.github.com/53d0af9d5fcaef8589d24803ab846b1b>
- python38Packages.fastapi <https://gist.github.com/8e2eff492404ad2afb4ca4ddcf9e2ff7>
- python38Packages.json-logging <https://gist.github.com/d1ca08231098cc64b958f507c189f749>
- python38Packages.starlette <https://gist.github.com/e196d7267de0dcf216247842eeb9d49c>
- python39Packages.dependency-injector <https://gist.github.com/404337e65958140fb6b2278fe26ce878>
- python39Packages.fastapi <https://gist.github.com/dae7bfb53bbdd99428dcd0a8da9ab0fb>
- python39Packages.json-logging <https://gist.github.com/c58a2d5712fb72b302866908e9458360>
- python39Packages.starlette <https://gist.github.com/9a79f4e30393297b30f1559ca8e9087d>

  2 packages built successfully:

- python38Packages.graphene
- python39Packages.graphene

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
