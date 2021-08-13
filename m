From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.azure-mgmt-loganalytics: 10.0.0 -> 11.0.0
Date: Fri, 13 Aug 2021 16:41:37 +0000
Message-ID: <133736.c898588406@nixpkgs.nixlore.dev>
In-Reply-To: <133736@nixpkgs.nixlore.dev>
References: <133736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133736#issuecomment-898588406
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133736` at 0f845cc4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-loganalytics
- python39Packages.azure-mgmt-loganalytics

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:37:0:
```
   |
37 |     description = "This is the Microsoft Azure Log Analytics Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
--------

Result of `nixpkgs-review pr 133736` at 0f845cc4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-loganalytics
- python39Packages.azure-mgmt-loganalytics

  3 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:37:0:
```
   |
37 |     description = "This is the Microsoft Azure Log Analytics Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
