From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsh: 4.9.3 -> 4.10.0
Date: Thu, 23 Sep 2021 22:16:34 +0000
Message-ID: <139233.c926204159@nixpkgs.nixlore.dev>
In-Reply-To: <139233@nixpkgs.nixlore.dev>
References: <139233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139233#issuecomment-926204159
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139233` at fda09976 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- diffoscopeMinimal
- python38Packages.telfhash
- python38Packages.tlsh
- python39Packages.telfhash
- python39Packages.tlsh

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tlsh/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tlsh/default.nix:28:0:
```
   |
28 |     description = "Trend Micro Locality Sensitive Hash";
   | ^
```
--------

Result of `nixpkgs-review pr 139233` at fda09976 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- diffoscope
- diffoscopeMinimal
- python38Packages.telfhash
- python38Packages.tlsh
- python39Packages.telfhash
- python39Packages.tlsh

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tlsh/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tlsh/default.nix:28:0:
```
   |
28 |     description = "Trend Micro Locality Sensitive Hash";
   | ^
```
