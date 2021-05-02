From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix build by allowing newer versions of aniso8601
Date: Sun, 02 May 2021 21:52:50 +0000
Message-ID: <121537.c830889050@nixpkgs.nixlore.dev>
In-Reply-To: <121537@nixpkgs.nixlore.dev>
References: <121537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121537#issuecomment-830889050
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121537` at 742adf76 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/73fe2d94914b961c7da12ddd308002fa>
- python38Packages.starlette <https://gist.github.com/2dd1aa6f58cdc2dd7c9aa49fac0d1a72>
- python39Packages.fastapi <https://gist.github.com/06f2370220cda83a4cc3d8bb9044f376>
- python39Packages.starlette <https://gist.github.com/03f0a95fbafa1d2676aa53e60632f954>

  2 packages built successfully:

- python38Packages.graphene
- python39Packages.graphene

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121537` at 742adf76 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/4671f818939e559e3dfd04b739ac140b>
- python38Packages.starlette <https://gist.github.com/57ea5ed9242e274b7211cc5bd03c374b>
- python39Packages.fastapi <https://gist.github.com/a96ca033473690e18b07f448452ab73b>
- python39Packages.starlette <https://gist.github.com/a3e2a23c8a5dbc1d3a84c3bddd2e09c0>

  2 packages built successfully:

- python38Packages.graphene
- python39Packages.graphene

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
