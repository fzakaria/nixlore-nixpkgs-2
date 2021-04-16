From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvmomi: fix the build
Date: Fri, 16 Apr 2021 15:15:19 +0000
Message-ID: <119616.c821248261@nixpkgs.nixlore.dev>
In-Reply-To: <119616@nixpkgs.nixlore.dev>
References: <119616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119616#issuecomment-821248261
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119616` at d4827fcb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- cot (python38Packages.cot)
- python38Packages.pyvmomi
- python39Packages.cot
- python39Packages.pyvmomi

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyvmomi/default.nix:20:0:
```
   |
20 |     description = "Python SDK for the VMware vSphere API that allows you to manage ESX, ESXi, and vCenter";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyvmomi/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 119616` at d4827fcb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- cot (python38Packages.cot)
- python38Packages.pyvmomi
- python39Packages.cot
- python39Packages.pyvmomi

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyvmomi/default.nix:20:0:
```
   |
20 |     description = "Python SDK for the VMware vSphere API that allows you to manage ESX, ESXi, and vCenter";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyvmomi/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
