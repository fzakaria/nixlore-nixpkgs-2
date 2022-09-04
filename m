From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.sanic: 22.3.2 -> 22.6.2
Date: Sun, 04 Sep 2022 22:09:33 +0000
Message-ID: <189268.c1236423774@nixpkgs.nixlore.dev>
In-Reply-To: <189268@nixpkgs.nixlore.dev>
References: <189268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189268#issuecomment-1236423774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 189268` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python310Packages.pytest-sanic
- python39Packages.pytest-sanic

21 packages built:

- dyndnsc
- python310Packages.aioquic
- python310Packages.elastic-apm
- python310Packages.entrance
- python310Packages.entrance-with-router-features
- python310Packages.json-logging
- python310Packages.pylsqpack
- python310Packages.sanic
- python310Packages.sanic-auth
- python310Packages.sanic-testing
- python310Packages.strawberry-graphql
- python39Packages.aioquic
- python39Packages.elastic-apm
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.json-logging
- python39Packages.pylsqpack
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.strawberry-graphql

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.entrance:

got build log for '/nix/store/m3322zd6qwlymqg77gqyy3fpvyc8wx6b-python3.10-entrance-1.1.17' from 'daemon'
When evaluating attribute ‘python310Packages.entrance’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/entrance/default.nix:39:
```
   |
39 |     description = "A server framework for web apps with an Elm frontend";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.entrance-with-router-features:

got build log for '/nix/store/nphjb8j3s7vny961bil80q4s2rasflfr-python3.10-entrance-1.1.17' from 'daemon'
When evaluating attribute ‘python310Packages.entrance-with-router-features’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/entrance/default.nix:39:
```
   |
39 |     description = "A server framework for web apps with an Elm frontend";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.sanic:

got build log for '/nix/store/mpw04xa8msaiyflbqsarmwjdx7rd9ns2-python3.10-sanic-22.6.2' from 'daemon'
When evaluating attribute ‘python310Packages.sanic’:
warning: unused-argument
Unused argument: `pytest-benchmark`.
Near pkgs/development/python-modules/sanic/default.nix:12:3:
```
   |
12 | , pytest-benchmark
   |   ^
```
warning: unused-argument
Unused argument: `pytest-sugar`.
Near pkgs/development/python-modules/sanic/default.nix:13:3:
```
   |
13 | , pytest-sugar
   |   ^
```
warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/sanic/default.nix:16:3:
```
   |
16 | , pythonAtLeast
   |   ^
```
python310Packages.sanic-testing:

got build log for '/nix/store/91xxj4lscgmv82wcykgjszzn6z018by8-python3.10-sanic-testing-22.3.1' from 'daemon'
When evaluating attribute ‘python310Packages.sanic-testing’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sanic-testing/default.nix:50:
```
   |
50 |     description = "Core testing clients for the Sanic web framework";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.entrance:

got build log for '/nix/store/sln8brin3cqwja6j3q19p48jxmilvf92-python3.9-entrance-1.1.17' from 'daemon'
When evaluating attribute ‘python39Packages.entrance’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/entrance/default.nix:39:
```
   |
39 |     description = "A server framework for web apps with an Elm frontend";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.entrance-with-router-features:

got build log for '/nix/store/1slr7cm9hdbwiq719w62xzg7j55gs44g-python3.9-entrance-1.1.17' from 'daemon'
When evaluating attribute ‘python39Packages.entrance-with-router-features’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/entrance/default.nix:39:
```
   |
39 |     description = "A server framework for web apps with an Elm frontend";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.sanic:

got build log for '/nix/store/n3fv6np1js8la7a7jkvwccshpjldrzaz-python3.9-sanic-22.6.2' from 'daemon'
When evaluating attribute ‘python39Packages.sanic’:
warning: unused-argument
Unused argument: `pytest-benchmark`.
Near pkgs/development/python-modules/sanic/default.nix:12:3:
```
   |
12 | , pytest-benchmark
   |   ^
```
warning: unused-argument
Unused argument: `pytest-sugar`.
Near pkgs/development/python-modules/sanic/default.nix:13:3:
```
   |
13 | , pytest-sugar
   |   ^
```
warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/sanic/default.nix:16:3:
```
   |
16 | , pythonAtLeast
   |   ^
```
python39Packages.sanic-testing:

got build log for '/nix/store/p0799pxc3a83b38b6p1gy025kwp93aam-python3.9-sanic-testing-22.3.1' from 'daemon'
When evaluating attribute ‘python39Packages.sanic-testing’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sanic-testing/default.nix:50:
```
   |
50 |     description = "Core testing clients for the Sanic web framework";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
