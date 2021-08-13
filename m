From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dash-table: 4.11.3 -> 4.12.0
Date: Fri, 13 Aug 2021 22:42:07 +0000
Message-ID: <133752.c898755246@nixpkgs.nixlore.dev>
In-Reply-To: <133752@nixpkgs.nixlore.dev>
References: <133752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133752#issuecomment-898755246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133752` at ed605d4a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dash <https://gist.github.com/b6e231324361afc439c258a91fe7ef4e>
- python39Packages.dash <https://gist.github.com/275250ed892bfd7295bac24525929aa5>

  2 packages built successfully:

- python38Packages.dash-table
- python39Packages.dash-table

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-table/default.nix:19:0:
```
   |
19 |     description = "A First-Class Interactive DataTable for Dash";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133752` at ed605d4a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dash <https://gist.github.com/ae5f3ba3e2569dd2c919f186db2471bd>
- python39Packages.dash <https://gist.github.com/5f78e5db86c6cfe44c644fb833505761>

  2 packages built successfully:

- python38Packages.dash-table
- python39Packages.dash-table

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-table/default.nix:19:0:
```
   |
19 |     description = "A First-Class Interactive DataTable for Dash";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
