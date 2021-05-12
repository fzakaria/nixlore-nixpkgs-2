From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsh: 4.5.0 -> 4.6.0
Date: Wed, 12 May 2021 17:31:22 +0000
Message-ID: <122745.c839962471@nixpkgs.nixlore.dev>
In-Reply-To: <122745@nixpkgs.nixlore.dev>
References: <122745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122745#issuecomment-839962471
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122745` at 974a9f16 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- diffoscope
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

Result of `nixpkgs-review pr 122745` at 974a9f16 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.telfhash
- python39Packages.telfhash

  3 packages built successfully:

- diffoscope
- python38Packages.tlsh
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
