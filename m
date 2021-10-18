From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-containerservice: 16.2.0 -> 16.3.0
Date: Mon, 18 Oct 2021 18:14:34 +0000
Message-ID: <142110.c946036954@nixpkgs.nixlore.dev>
In-Reply-To: <142110@nixpkgs.nixlore.dev>
References: <142110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142110#issuecomment-946036954
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142110` at dfe3b148 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 142110` at dfe3b148 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
