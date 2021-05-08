From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlrose: fix build
Date: Sat, 08 May 2021 16:51:56 +0000
Message-ID: <122207.c835427421@nixpkgs.nixlore.dev>
In-Reply-To: <122207@nixpkgs.nixlore.dev>
References: <122207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122207#issuecomment-835427421
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122207` at e3937c7c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.mlrose <https://gist.github.com/aed609bcc2e8b55f7d055e29d67bd276>
- python39Packages.mlrose <https://gist.github.com/2262ae63e08a88d5a5e19d107ecca3c6>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122207` at e3937c7c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.mlrose <https://gist.github.com/d886b8c1dee873a8c673cfb9af4be3e0>

  1 package built successfully:

- python38Packages.mlrose

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
