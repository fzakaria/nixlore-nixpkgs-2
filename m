From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodepy-runtime: init at 1.7.3; pythonPackages.localimport: init at 1.7.3
Date: Sun, 28 Mar 2021 02:48:09 +0000
Message-ID: <117856.c808835176@nixpkgs.nixlore.dev>
In-Reply-To: <117856@nixpkgs.nixlore.dev>
References: <117856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117856#issuecomment-808835176
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117856` at b7dc3afe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- nodepy-runtime (python38Packages.nodepy-runtime)
- python38Packages.localimport
- python39Packages.localimport
- python39Packages.nodepy-runtime

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/localimport/default.nix:17:0:
```
   |
17 |     description = "Isolated import of Python modules";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/nodepy-runtime/default.nix:26:0:
```
   |
26 |     description = "Runtime for Python inspired by Node.JS";
   | ^
```
--------

Result of `nixpkgs-review pr 117856` at b7dc3afe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- nodepy-runtime (python38Packages.nodepy-runtime)
- python38Packages.localimport
- python39Packages.localimport
- python39Packages.nodepy-runtime

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/localimport/default.nix:17:0:
```
   |
17 |     description = "Isolated import of Python modules";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/nodepy-runtime/default.nix:26:0:
```
   |
26 |     description = "Runtime for Python inspired by Node.JS";
   | ^
```
