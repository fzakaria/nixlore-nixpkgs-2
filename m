From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypi-mirror: init at 4.0.6
Date: Mon, 16 Aug 2021 09:18:46 +0000
Message-ID: <134276.c899358603@nixpkgs.nixlore.dev>
In-Reply-To: <134276@nixpkgs.nixlore.dev>
References: <134276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134276#issuecomment-899358603
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134276` at 975dce04 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.python-pypi-mirror
- python39Packages.python-pypi-mirror

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/python-pypi-mirror/default.nix:21:0:
```
   |
21 |     description = "A script to create a partial PyPI mirror";
   | ^
```
--------

Result of `nixpkgs-review pr 134276` at 6553ddde run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pypi-mirror

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/tools/pypi-mirror/default.nix:19:0:
```
   |
19 |     description = "A script to create a partial PyPI mirror";
   | ^
```
