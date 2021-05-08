From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 0.90 -> 1.4.1
Date: Sat, 08 May 2021 19:50:13 +0000
Message-ID: <122234.c835488495@nixpkgs.nixlore.dev>
In-Reply-To: <122234@nixpkgs.nixlore.dev>
References: <122234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122234#issuecomment-835488495
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122234` at a1207713 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.dask-xgboost
- python38Packages.optuna
- python39Packages.dask-xgboost
- python39Packages.optuna

  2 packages failed to build:

- python38Packages.xgboost <https://gist.github.com/004071f35ede63b82ef15c6d78c7746a>
- python39Packages.xgboost <https://gist.github.com/07baa7ff5c56d5f5311018d9dedae0ae>

  1 package built successfully:

- xgboost

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122234` at a1207713 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.dask-xgboost
- python38Packages.optuna
- python39Packages.dask-xgboost
- python39Packages.optuna

  4 packages built successfully:

- haskellPackages.xgboost-haskell
- python38Packages.xgboost
- python39Packages.xgboost
- xgboost
