From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-web: 4.0.0 -> 5.0.0
Date: Thu, 09 Sep 2021 03:55:18 +0000
Message-ID: <137151.c915741029@nixpkgs.nixlore.dev>
In-Reply-To: <137151@nixpkgs.nixlore.dev>
References: <137151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137151#issuecomment-915741029
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137151` at 676aac10 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 137151` at 676aac10 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
