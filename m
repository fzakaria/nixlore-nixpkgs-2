From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.sparse: 0.12.0 -> 0.13.0
Date: Sun, 29 Aug 2021 21:06:13 +0000
Message-ID: <136113.c907872660@nixpkgs.nixlore.dev>
In-Reply-To: <136113@nixpkgs.nixlore.dev>
References: <136113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136113#issuecomment-907872660
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136113` at 7af45d85 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.clifford <https://gist.github.com/c7fd08f22a3ebe42cae294e5b8631dcf>
- python39Packages.clifford <https://gist.github.com/953b366de544ba2a744e212c170b2c85>

  4 packages built successfully:

- python38Packages.sparse
- python38Packages.tensorly
- python39Packages.sparse
- python39Packages.tensorly

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136113` at 7af45d85 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.clifford <https://gist.github.com/70c49a8afe88a25c0873c059e9b71187>
- python39Packages.clifford <https://gist.github.com/dfd92b689e972bc897da05faaaf88e9e>

  4 packages built successfully:

- python38Packages.sparse
- python38Packages.tensorly
- python39Packages.sparse
- python39Packages.tensorly

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
