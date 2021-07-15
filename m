From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graphqlclient: init at 0.2.4
Date: Thu, 15 Jul 2021 10:52:41 +0000
Message-ID: <130261.c880596918@nixpkgs.nixlore.dev>
In-Reply-To: <130261@nixpkgs.nixlore.dev>
References: <130261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130261#issuecomment-880596918
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130261` at 087972fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.graphqlclient
- python39Packages.graphqlclient

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/graphqlclient/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/graphqlclient/default.nix:20:0:
```
   |
20 |     description = "Simple GraphQL client for Python 2.7+";
   | ^
```
--------

Result of `nixpkgs-review pr 130261` at 087972fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.graphqlclient
- python39Packages.graphqlclient

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/graphqlclient/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/graphqlclient/default.nix:20:0:
```
   |
20 |     description = "Simple GraphQL client for Python 2.7+";
   | ^
```
