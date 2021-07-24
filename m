From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.environmental-override: init at 0.1.2
Date: Sat, 24 Jul 2021 14:59:11 +0000
Message-ID: <131300.c886064872@nixpkgs.nixlore.dev>
In-Reply-To: <131300@nixpkgs.nixlore.dev>
References: <131300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131300#issuecomment-886064872
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131300` at fd86958b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.environmental-override
- python39Packages.environmental-override

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/environmental-override/default.nix:15:3:
```
   |
15 |   meta = {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/environmental-override/default.nix:16:0:
```
   |
16 |     description = "Easily configure apps using simple environmental overrides";
   | ^
```
--------

Result of `nixpkgs-review pr 131300` at fd86958b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.environmental-override
- python39Packages.environmental-override

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/environmental-override/default.nix:16:0:
```
   |
16 |     description = "Easily configure apps using simple environmental overrides";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/environmental-override/default.nix:15:3:
```
   |
15 |   meta = {
   |   ^
```
