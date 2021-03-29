From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: mypy-protobuf: 1.23 -> 2.4
Date: Mon, 29 Mar 2021 21:03:32 +0000
Message-ID: <117971.c809712667@nixpkgs.nixlore.dev>
In-Reply-To: <117971@nixpkgs.nixlore.dev>
References: <117971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117971#issuecomment-809712667
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117971` at ab3dd3db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.mypy-protobuf
- python38Packages.ortools
- python39Packages.mypy-protobuf
- python39Packages.ortools

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/mypy-protobuf/default.nix:17:0:
```
   |
17 |     description = "Generate mypy stub files from protobuf specs";
   | ^
```
--------

Result of `nixpkgs-review pr 117971` at ab3dd3db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.mypy-protobuf
- python38Packages.ortools
- python39Packages.mypy-protobuf
- python39Packages.ortools

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/mypy-protobuf/default.nix:17:0:
```
   |
17 |     description = "Generate mypy stub files from protobuf specs";
   | ^
```
