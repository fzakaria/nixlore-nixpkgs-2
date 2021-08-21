From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-web: 3.0.0 -> 4.0.0
Date: Sat, 21 Aug 2021 22:14:10 +0000
Message-ID: <135076.c903182535@nixpkgs.nixlore.dev>
In-Reply-To: <135076@nixpkgs.nixlore.dev>
References: <135076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135076#issuecomment-903182535
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135076` at 507ed3a6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-web
- python39Packages.azure-mgmt-web

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-web/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Web Apps Management Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 135076` at 507ed3a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-web
- python39Packages.azure-mgmt-web

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-web/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Web Apps Management Client Library";
   | ^
```
