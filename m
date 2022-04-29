From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt-2-simple: init at 0.8.1
Date: Fri, 29 Apr 2022 10:21:14 +0000
Message-ID: <170713.r957541493@nixpkgs.nixlore.dev>
In-Reply-To: <170713@nixpkgs.nixlore.dev>
References: <170713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170713#pullrequestreview-957541493
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a semi-automatic executed nixpkgs-review with nixpkgs-review-checks extension. It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of nixpkgs-review pr 170713 run on x86_64-linux 1

2 packages built:

- python310Packages.gpt-2-simple
- python39Packages.gpt-2-simple

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.gpt-2-simple:

got build log for '/nix/store/4lfh5rik5v8zq98xarfmyabg28hpz2nv-python3.10-gpt-2-simple-0.8.1' from 'daemon'
When evaluating attribute ‘python310Packages.gpt-2-simple’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/gpt-2-simple/default.nix:20:

────────────────────
   |
20 |     description =
   | ^
────────────────────

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
warning: unused-argument
Unused argument: pytestCheckHook.
Near pkgs/development/python-modules/gpt-2-simple/default.nix:1:45:

────────────────────
  |
1 | { lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook, regex, requests
  |                                             ^
────────────────────
