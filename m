From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.16.8 -> 0.18.0
Date: Mon, 14 Jun 2021 09:22:46 +0000
Message-ID: <126817.c860536697@nixpkgs.nixlore.dev>
In-Reply-To: <126817@nixpkgs.nixlore.dev>
References: <126817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126817#issuecomment-860536697
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126817` at ef3c2016 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- khal
- python38Packages.click-threading
- vdirsyncer (python38Packages.vdirsyncer)
- python39Packages.click-threading
- python39Packages.vdirsyncer

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/click-threading/default.nix:29:3:
```
   |
29 |   meta = {
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/vdirsyncer/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/click-threading/default.nix:31:0:
```
   |
31 |     description = "Multithreaded Click apps made easy";
   | ^
```
--------

Result of `nixpkgs-review pr 126817` at ef3c2016 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- khal
- python38Packages.click-threading
- vdirsyncer (python38Packages.vdirsyncer)
- python39Packages.click-threading
- python39Packages.vdirsyncer

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/click-threading/default.nix:31:0:
```
   |
31 |     description = "Multithreaded Click apps made easy";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/vdirsyncer/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/click-threading/default.nix:29:3:
```
   |
29 |   meta = {
   |   ^
```
