From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.tern: init at 2.5.0
Date: Tue, 20 Apr 2021 23:07:48 +0000
Message-ID: <119995.c823658467@nixpkgs.nixlore.dev>
In-Reply-To: <119995@nixpkgs.nixlore.dev>
References: <119995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119995#issuecomment-823658467
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119995` at 7db5e44f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.debut
- python38Packages.tern
- python39Packages.debut
- python39Packages.tern

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/development/python-modules/tern/default.nix:4:3:
```
  |
4 | , fetchFromGitHub
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tern/default.nix:51:0:
```
   |
51 |     description = "A software composition analysis tool and Python library that generates a Software Bill of Materials for container images and Dockerfiles.";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/debut/default.nix:28:0:
```
   |
28 |     description = "A python library to parse Debian deb822-style control and copyright files ";
   | ^
```
--------

Result of `nixpkgs-review pr 119995` at 7db5e44f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.debut
- python38Packages.tern
- python39Packages.debut
- python39Packages.tern

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/development/python-modules/tern/default.nix:4:3:
```
  |
4 | , fetchFromGitHub
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tern/default.nix:51:0:
```
   |
51 |     description = "A software composition analysis tool and Python library that generates a Software Bill of Materials for container images and Dockerfiles.";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/debut/default.nix:28:0:
```
   |
28 |     description = "A python library to parse Debian deb822-style control and copyright files ";
   | ^
```
