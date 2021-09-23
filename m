From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jdatetime: 3.6.2 -> 3.6.4
Date: Thu, 23 Sep 2021 17:05:03 +0000
Message-ID: <139195.c925996621@nixpkgs.nixlore.dev>
In-Reply-To: <139195@nixpkgs.nixlore.dev>
References: <139195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139195#issuecomment-925996621
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139195` at d6e60ba7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.jdatetime
- python39Packages.jdatetime

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jdatetime/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/jdatetime/default.nix:15:0:
```
   |
15 |     description = "Jalali datetime binding for python";
   | ^
```
--------

Result of `nixpkgs-review pr 139195` at d6e60ba7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.jdatetime
- python39Packages.jdatetime

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/jdatetime/default.nix:15:0:
```
   |
15 |     description = "Jalali datetime binding for python";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jdatetime/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
