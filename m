From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.promise: fix tests
Date: Mon, 22 Mar 2021 15:41:07 +0000
Message-ID: <117230.c804162766@nixpkgs.nixlore.dev>
In-Reply-To: <117230@nixpkgs.nixlore.dev>
References: <117230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117230#issuecomment-804162766
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117230` at 2e90e558 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/dc65bc4fc7c9a1f146a6932ea176e814>
- python39Packages.fastapi <https://gist.github.com/8ebe1519f5e58f15b1194116009c50cf>

  8 packages built successfully:

- python38Packages.graphene
- python38Packages.graphql-server-core
- python38Packages.promise
- python38Packages.starlette
- python39Packages.graphene
- python39Packages.graphql-server-core
- python39Packages.promise
- python39Packages.starlette

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117230` at 2e90e558 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/51858f7a34f951d5c447001dfb6ee49b>
- python39Packages.fastapi <https://gist.github.com/d6071f021f07951a279d38698323b3f6>

  8 packages built successfully:

- python38Packages.graphene
- python38Packages.graphql-server-core
- python38Packages.promise
- python38Packages.starlette
- python39Packages.graphene
- python39Packages.graphql-server-core
- python39Packages.promise
- python39Packages.starlette

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
