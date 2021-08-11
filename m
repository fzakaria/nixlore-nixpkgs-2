From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yfinance: 0.1.61 -> 0.1.63
Date: Wed, 11 Aug 2021 03:47:14 +0000
Message-ID: <133423.c896476969@nixpkgs.nixlore.dev>
In-Reply-To: <133423@nixpkgs.nixlore.dev>
References: <133423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133423#issuecomment-896476969
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133423` at 652340f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.yfinance
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.yfinance

--------

Result of `nixpkgs-review pr 133423` at 652340f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.qiskit <https://gist.github.com/b7ed3eb58709435c8cfda815e1f966ad>
- python38Packages.qiskit-aqua <https://gist.github.com/78fe9e1e85a8946b12224984a80d3a06>
- python39Packages.qiskit <https://gist.github.com/0f84e91f2fb048917562ff2b54c6b7b4>
- python39Packages.qiskit-aqua <https://gist.github.com/514a7d1caacc2bf43991727dbcbb8db2>

  2 packages built successfully:

- python38Packages.yfinance
- python39Packages.yfinance

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
