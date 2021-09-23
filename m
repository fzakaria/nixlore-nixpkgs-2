From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.5.0 -> 2.6.0
Date: Thu, 23 Sep 2021 05:44:24 +0000
Message-ID: <139089.c925520998@nixpkgs.nixlore.dev>
In-Reply-To: <139089@nixpkgs.nixlore.dev>
References: <139089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139089#issuecomment-925520998
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139089` at 1dd63312 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nats-server
- python38Packages.asyncio-nats-client
- python39Packages.asyncio-nats-client

--------

Result of `nixpkgs-review pr 139089` at 1dd63312 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.asyncio-nats-client <https://gist.github.com/2d48dda464703d8f484e0fb982815b38>

  2 packages built successfully:

- nats-server
- python38Packages.asyncio-nats-client

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
