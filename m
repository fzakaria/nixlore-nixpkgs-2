From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.0 -> 13.3
Date: Sat, 06 Mar 2021 20:21:46 +0000
Message-ID: <115287.c792047998@nixpkgs.nixlore.dev>
In-Reply-To: <115287@nixpkgs.nixlore.dev>
References: <115287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115287#issuecomment-792047998
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115287` at 9d2811db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.python-telegram-bot <https://gist.github.com/d5abb332503961d4823165e33ef0ed80>
- python39Packages.python-telegram-bot <https://gist.github.com/2ac0f27f67017e252ef0ea9529de677a>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/python-telegram-bot/default.nix:40:5:
```
   |
40 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 115287` at 9d2811db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.python-telegram-bot <https://gist.github.com/b1119e189e60a1192f1a0d2ea4e26af6>
- python39Packages.python-telegram-bot <https://gist.github.com/164b6d0d01c6daa8009c54df9e661e39>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/python-telegram-bot/default.nix:40:5:
```
   |
40 |     license = licenses.lgpl3;
   |     ^
```
