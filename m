From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.databricks-cli: 0.14.3 -> 0.15.0
Date: Fri, 13 Aug 2021 22:32:55 +0000
Message-ID: <133755.c898752664@nixpkgs.nixlore.dev>
In-Reply-To: <133755@nixpkgs.nixlore.dev>
References: <133755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133755#issuecomment-898752664
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133755` at 8d6e9c27 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- mlflow-server <https://gist.github.com/5177b9b96aef4889edcefb393d2934a2>
- python38Packages.mlflow <https://gist.github.com/54a857cb66ae96487e845adec6fb1ca0>
- python39Packages.mlflow <https://gist.github.com/e4889a6c1e8bb04ee8e5d56f37f61aaa>

  2 packages built successfully:

- python38Packages.databricks-cli
- python39Packages.databricks-cli

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/databricks-cli/default.nix:37:0:
```
   |
37 |     description = "A command line interface for Databricks";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133755` at 8d6e9c27 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- mlflow-server <https://gist.github.com/9779e5bc4d25e6a7924b2d3fdc498de7>
- python38Packages.mlflow <https://gist.github.com/21821f853d5234ab55d75c75d21280f1>
- python39Packages.mlflow <https://gist.github.com/c2d201fddf85205418894f69005cddea>

  2 packages built successfully:

- python38Packages.databricks-cli
- python39Packages.databricks-cli

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/databricks-cli/default.nix:37:0:
```
   |
37 |     description = "A command line interface for Databricks";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
