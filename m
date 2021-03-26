From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.lightgbm: 3.1.1 -> 3.2.0
Date: Fri, 26 Mar 2021 13:52:47 +0000
Message-ID: <117689.c808237000@nixpkgs.nixlore.dev>
In-Reply-To: <117689@nixpkgs.nixlore.dev>
References: <117689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117689#issuecomment-808237000
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117689` at dea14faf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  1 package skipped due to time constraints:

- python39Packages.lightgbm

  1 package built successfully:

- python38Packages.lightgbm

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/lightgbm/default.nix:57:0:
```
   |
57 |     description = "A fast, distributed, high performance gradient boosting (GBDT, GBRT, GBM or MART) framework";
   | ^
```
--------

Result of `nixpkgs-review pr 117689` at dea14faf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  2 packages built successfully:

- python38Packages.lightgbm
- python39Packages.lightgbm

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/lightgbm/default.nix:57:0:
```
   |
57 |     description = "A fast, distributed, high performance gradient boosting (GBDT, GBRT, GBM or MART) framework";
   | ^
```
