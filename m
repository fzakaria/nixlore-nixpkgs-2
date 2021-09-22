From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pytelegrambotapi: 4.0.0 -> 4.0.1
Date: Wed, 22 Sep 2021 23:08:02 +0000
Message-ID: <139027.c925391561@nixpkgs.nixlore.dev>
In-Reply-To: <139027@nixpkgs.nixlore.dev>
References: <139027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139027#issuecomment-925391561
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139027` at 874b4d17 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pytelegrambotapi
- python39Packages.pytelegrambotapi

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:16:0:
```
   |
16 |     description = "A simple, but extensible Python implementation for the Telegram Bot API";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 139027` at 874b4d17 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pytelegrambotapi
- python39Packages.pytelegrambotapi

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:16:0:
```
   |
16 |     description = "A simple, but extensible Python implementation for the Telegram Bot API";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
