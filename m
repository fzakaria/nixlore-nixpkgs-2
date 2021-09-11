From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-containerservice: 16.1.0 -> 16.2.0
Date: Sat, 11 Sep 2021 06:41:40 +0000
Message-ID: <137341.c917353205@nixpkgs.nixlore.dev>
In-Reply-To: <137341@nixpkgs.nixlore.dev>
References: <137341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137341#issuecomment-917353205
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137341` at 04c4a6d2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-containerservice
- python39Packages.azure-mgmt-containerservice

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-containerservice/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Container Service Management Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 137341` at 04c4a6d2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- azure-cli <https://gist.github.com/f1c5ec65bdbe820585a7e722c509623b>

  2 packages built successfully:

- python38Packages.azure-mgmt-containerservice
- python39Packages.azure-mgmt-containerservice

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-containerservice/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Container Service Management Client Library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
