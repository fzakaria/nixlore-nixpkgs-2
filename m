From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crytic-compile: 0.1.13 -> 0.2.0
Date: Thu, 15 Jul 2021 03:27:26 +0000
Message-ID: <130241.c880363438@nixpkgs.nixlore.dev>
In-Reply-To: <130241@nixpkgs.nixlore.dev>
References: <130241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130241#issuecomment-880363438
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130241` at 668efc9f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.manticore <https://gist.github.com/cc403ba741a9249a6c163398c2f6a809>
- python39Packages.manticore <https://gist.github.com/0dd91329a0d11f03d6d258c6a1382636>

  2 packages skipped due to time constraints:

- slither-analyzer (python38Packages.slither-analyzer)
- python39Packages.slither-analyzer

  2 packages built successfully:

- python38Packages.crytic-compile
- python39Packages.crytic-compile

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130241` at 668efc9f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.crytic-compile
- python38Packages.manticore
- slither-analyzer (python38Packages.slither-analyzer)
- python39Packages.crytic-compile
- python39Packages.manticore
- python39Packages.slither-analyzer
