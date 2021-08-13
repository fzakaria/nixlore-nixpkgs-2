From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.azure-mgmt-compute: 22.0.0 -> 22.1.0
Date: Fri, 13 Aug 2021 16:26:42 +0000
Message-ID: <133735.c898580228@nixpkgs.nixlore.dev>
In-Reply-To: <133735@nixpkgs.nixlore.dev>
References: <133735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133735#issuecomment-898580228
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133735` at 66f9d3e9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- appdaemon
- azure-cli
- python38Packages.azure-mgmt-compute
- python39Packages.azure-mgmt-compute

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-compute/default.nix:29:0:
```
   |
29 |     description = "This is the Microsoft Azure Compute Management Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 133735` at 66f9d3e9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- appdaemon
- azure-cli
- python38Packages.azure-mgmt-compute
- python39Packages.azure-mgmt-compute

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-compute/default.nix:29:0:
```
   |
29 |     description = "This is the Microsoft Azure Compute Management Client Library";
   | ^
```
