From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphql-core: 3.1.3 -> 3.1.4
Date: Tue, 27 Apr 2021 23:18:16 +0000
Message-ID: <120944.c828010846@nixpkgs.nixlore.dev>
In-Reply-To: <120944@nixpkgs.nixlore.dev>
References: <120944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120944#issuecomment-828010846
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120944` at d1af4bf9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/b473aceea289753efe27b42411504008>
- python38Packages.graphene <https://gist.github.com/db02bf2d49aab938be24da4e67e7cbe9>
- python38Packages.starlette <https://gist.github.com/6a8030758369e28e07d54071e9ed4d22>
- python39Packages.fastapi <https://gist.github.com/40ba8385df91aecf2c63498eb44617fc>
- python39Packages.graphene <https://gist.github.com/0c8c6762e1e3bacc4c16529a2b4193fe>
- python39Packages.starlette <https://gist.github.com/e4911b56ea3c260271330d00e7d2b054>

  6 packages built successfully:

- python38Packages.graphql-core
- python38Packages.graphql-relay
- python38Packages.graphql-server-core
- python39Packages.graphql-core
- python39Packages.graphql-relay
- python39Packages.graphql-server-core

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120944` at d1af4bf9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/d98e3fb9d8c74fa1fc35f0fcd6c6ca08>
- python38Packages.graphene <https://gist.github.com/9d61632effbe31b4d2bd75ee16835874>
- python38Packages.starlette <https://gist.github.com/04c384b0040b31553ebad13003aab1af>
- python39Packages.fastapi <https://gist.github.com/6440e9f81b8a6fe5faaf79ee3bea7061>
- python39Packages.graphene <https://gist.github.com/3e9cbefac316e107578e7793608a20fb>
- python39Packages.starlette <https://gist.github.com/f2bfcf7d67d69b359510e1cecf35d2a3>

  6 packages built successfully:

- python38Packages.graphql-core
- python38Packages.graphql-relay
- python38Packages.graphql-server-core
- python39Packages.graphql-core
- python39Packages.graphql-relay
- python39Packages.graphql-server-core

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
