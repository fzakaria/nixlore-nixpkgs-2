From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pytelegrambotapi: 3.8.3 -> 4.0.0
Date: Tue, 31 Aug 2021 12:40:31 +0000
Message-ID: <136262.c909199680@nixpkgs.nixlore.dev>
In-Reply-To: <136262@nixpkgs.nixlore.dev>
References: <136262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136262#issuecomment-909199680
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136262` at f4584e71 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pytelegrambotapi
- python39Packages.pytelegrambotapi

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:16:0:
```
   |
16 |     description = "A simple, but extensible Python implementation for the Telegram Bot API";
   | ^
```
--------

Result of `nixpkgs-review pr 136262` at f4584e71 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pytelegrambotapi
- python39Packages.pytelegrambotapi

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:17:5:
```
   |
17 |     license = licenses.gpl2;
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyTelegramBotAPI/default.nix:16:0:
```
   |
16 |     description = "A simple, but extensible Python implementation for the Telegram Bot API";
   | ^
```
