From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cxxfilt: init at 0.2.2
Date: Mon, 12 Apr 2021 16:58:23 +0000
Message-ID: <119239.c817971651@nixpkgs.nixlore.dev>
In-Reply-To: <119239@nixpkgs.nixlore.dev>
References: <119239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119239#issuecomment-817971651
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119239` at 7f0009dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.cxxfilt
- python39Packages.cxxfilt

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cxxfilt/default.nix:20:5:
```
   |
20 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/cxxfilt/default.nix:18:0:
```
   |
18 |     description = "Demangling C++ symbols in Python / interface to abi::__cxa_demangle";
   | ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/cxxfilt/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 119239` at 7f0009dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.cxxfilt <https://gist.github.com/2fc49dfc4e9e394eccd942f7a8d1d54a>
- python39Packages.cxxfilt <https://gist.github.com/559138391de10fb5da23f3b2504eab55>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cxxfilt/default.nix:20:5:
```
   |
20 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/cxxfilt/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
