From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedx-python: init at 0.4.3
Date: Tue, 20 Apr 2021 23:25:56 +0000
Message-ID: <120002.c823664319@nixpkgs.nixlore.dev>
In-Reply-To: <120002@nixpkgs.nixlore.dev>
References: <120002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120002#issuecomment-823664319
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120002` at c0e3f61e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cyclonedx-python
- python38Packages.requirements-parser
- python39Packages.requirements-parser

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/misc/cyclonedx-python/default.nix:36:0:
```
   |
36 |     description = "Creates CycloneDX Software Bill of Materials (SBOM) from Python projects";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.008s’
Near pkgs/development/python-modules/requirements-parser/default.nix:20:0:
```
   |
20 |     description = "A Pip requirements file parser";
   | ^
```
--------

Result of `nixpkgs-review pr 120002` at c0e3f61e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cyclonedx-python
- python38Packages.requirements-parser
- python39Packages.requirements-parser

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.006s’
Near pkgs/development/python-modules/requirements-parser/default.nix:20:0:
```
   |
20 |     description = "A Pip requirements file parser";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/misc/cyclonedx-python/default.nix:36:0:
```
   |
36 |     description = "Creates CycloneDX Software Bill of Materials (SBOM) from Python projects";
   | ^
```
