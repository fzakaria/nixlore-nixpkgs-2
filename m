From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.azure-mgmt-sql: 3.0.0 -> 3.0.1
Date: Fri, 13 Aug 2021 22:27:48 +0000
Message-ID: <133741.c898750980@nixpkgs.nixlore.dev>
In-Reply-To: <133741@nixpkgs.nixlore.dev>
References: <133741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133741#issuecomment-898750980
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133741` at ad102ffc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-sql
- python39Packages.azure-mgmt-sql

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-sql/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure SQL Management Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 133741` at ad102ffc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-sql
- python39Packages.azure-mgmt-sql

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-sql/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure SQL Management Client Library";
   | ^
```
