From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.azure-batch: 10.0.0 -> 11.0.0
Date: Sat, 14 Aug 2021 08:02:15 +0000
Message-ID: <133729.c898862368@nixpkgs.nixlore.dev>
In-Reply-To: <133729@nixpkgs.nixlore.dev>
References: <133729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133729#issuecomment-898862368
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133729` at 96d3260b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-batch
- python39Packages.azure-batch

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-batch/default.nix:29:0:
```
   |
29 |     description = "This is the Microsoft Azure Batch Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 133729` at 96d3260b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-batch
- python39Packages.azure-batch

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-batch/default.nix:29:0:
```
   |
29 |     description = "This is the Microsoft Azure Batch Client Library";
   | ^
```
