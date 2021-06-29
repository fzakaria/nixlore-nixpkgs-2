From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.portalocker: 1.7.0 -> 2.3.0
Date: Tue, 29 Jun 2021 08:54:19 +0000
Message-ID: <128562.c870409510@nixpkgs.nixlore.dev>
In-Reply-To: <128562@nixpkgs.nixlore.dev>
References: <128562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128562#issuecomment-870409510
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128562` at 825d255e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- chia <https://gist.github.com/20f50ee79ee422db1299b47298a5f8d2>

  11 packages built successfully:

- azure-cli
- python38Packages.applicationinsights
- python38Packages.azure-identity
- python38Packages.concurrent-log-handler
- python38Packages.msal-extensions
- python38Packages.portalocker
- python39Packages.applicationinsights
- python39Packages.azure-identity
- python39Packages.concurrent-log-handler
- python39Packages.msal-extensions
- python39Packages.portalocker

  3 suggestions:

- warning: unused-argument

Unused argument: `pytest-flake8`.
Near pkgs/development/python-modules/portalocker/default.nix:4:3:
```
  |
4 | , pytest-flake8
  |   ^
```
- warning: unused-argument

Unused argument: `pytestcov`.
Near pkgs/development/python-modules/portalocker/default.nix:3:3:
```
  |
3 | , pytestcov
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/msal-extensions/default.nix:39:0:
```
   |
39 |     description = "The Microsoft Authentication Library Extensions (MSAL-Extensions) for Python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128562` at 825d255e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- chia <https://gist.github.com/0618e40b1437253c9a692109566a67ef>

  11 packages built successfully:

- azure-cli
- python38Packages.applicationinsights
- python38Packages.azure-identity
- python38Packages.concurrent-log-handler
- python38Packages.msal-extensions
- python38Packages.portalocker
- python39Packages.applicationinsights
- python39Packages.azure-identity
- python39Packages.concurrent-log-handler
- python39Packages.msal-extensions
- python39Packages.portalocker

  3 suggestions:

- warning: unused-argument

Unused argument: `pytestcov`.
Near pkgs/development/python-modules/portalocker/default.nix:3:3:
```
  |
3 | , pytestcov
  |   ^
```
- warning: unused-argument

Unused argument: `pytest-flake8`.
Near pkgs/development/python-modules/portalocker/default.nix:4:3:
```
  |
4 | , pytest-flake8
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/msal-extensions/default.nix:39:0:
```
   |
39 |     description = "The Microsoft Authentication Library Extensions (MSAL-Extensions) for Python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
