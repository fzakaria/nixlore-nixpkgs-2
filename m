From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pytwitchapi: init at 2.3.2
Date: Sat, 14 Aug 2021 08:06:05 +0000
Message-ID: <133871.c898862838@nixpkgs.nixlore.dev>
In-Reply-To: <133871@nixpkgs.nixlore.dev>
References: <133871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133871#issuecomment-898862838
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133871` at 25ee8bf5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyTwitchAPI
- python39Packages.pyTwitchAPI

  2 suggestions:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pyTwitchAPI/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyTwitchAPI/default.nix:36:0:
```
   |
36 |     description = "A Python 3.7 implementation of the Twitch API and its Webhook";
   | ^
```
--------

Result of `nixpkgs-review pr 133871` at 25ee8bf5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyTwitchAPI
- python39Packages.pyTwitchAPI

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyTwitchAPI/default.nix:36:0:
```
   |
36 |     description = "A Python 3.7 implementation of the Twitch API and its Webhook";
   | ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pyTwitchAPI/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
