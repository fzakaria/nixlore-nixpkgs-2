From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.azure-mgmt-recoveryservicesbackup: 1.0.0 -> 2.0.0
Date: Fri, 13 Aug 2021 16:40:08 +0000
Message-ID: <133738.c898587598@nixpkgs.nixlore.dev>
In-Reply-To: <133738@nixpkgs.nixlore.dev>
References: <133738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133738#issuecomment-898587598
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133738` at 3017b8d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-recoveryservicesbackup
- python39Packages.azure-mgmt-recoveryservicesbackup

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix:33:0:
```
   |
33 |     description = "This is the Microsoft Azure Recovery Services Backup Management Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 133738` at 3017b8d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-recoveryservicesbackup
- python39Packages.azure-mgmt-recoveryservicesbackup

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix:33:0:
```
   |
33 |     description = "This is the Microsoft Azure Recovery Services Backup Management Client Library";
   | ^
```
