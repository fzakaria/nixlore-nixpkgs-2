From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pynamodb: 5.0.3 -> 5.1.0
Date: Thu, 19 Aug 2021 15:47:59 +0000
Message-ID: <134811.c902025411@nixpkgs.nixlore.dev>
In-Reply-To: <134811@nixpkgs.nixlore.dev>
References: <134811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134811#issuecomment-902025411
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134811` at 76a41d0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pynamodb
- python39Packages.pynamodb

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pynamodb/default.nix:25:0:
```
   |
25 |     description = "A Pythonic interface for Amazon’s DynamoDB that supports Python 2 and 3.";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynamodb/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 134811` at 76a41d0e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pynamodb
- python39Packages.pynamodb

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynamodb/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pynamodb/default.nix:25:0:
```
   |
25 |     description = "A Pythonic interface for Amazon’s DynamoDB that supports Python 2 and 3.";
   | ^
```
