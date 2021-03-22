From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jupyterlab: 3.0.11 -> 3.0.12
Date: Mon, 22 Mar 2021 03:57:53 +0000
Message-ID: <117166.c803743174@nixpkgs.nixlore.dev>
In-Reply-To: <117166@nixpkgs.nixlore.dev>
References: <117166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117166#issuecomment-803743174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117166` at 70d52487 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.jupyterlab
- python39Packages.jupyterlab

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/jupyterlab/default.nix:31:0:
```
   |
31 |     description = "Jupyter lab environment notebook server extension.";
   | ^
```
--------

Result of `nixpkgs-review pr 117166` at 70d52487 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.jupyterlab
- python39Packages.jupyterlab

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/jupyterlab/default.nix:31:0:
```
   |
31 |     description = "Jupyter lab environment notebook server extension.";
   | ^
```
