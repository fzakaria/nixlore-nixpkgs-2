From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyscard: 2.0.1 -> 2.0.2
Date: Thu, 23 Sep 2021 22:14:59 +0000
Message-ID: <139231.c926203423@nixpkgs.nixlore.dev>
In-Reply-To: <139231@nixpkgs.nixlore.dev>
References: <139231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139231#issuecomment-926203423
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139231` at 7c47e9dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- electrum
- electrum-ltc

  12 packages built successfully:

- electron-cash
- gen-oath-safe
- python38Packages.btchip
- python38Packages.emv
- python38Packages.pysatochip
- python38Packages.pyscard
- python39Packages.btchip
- python39Packages.emv
- python39Packages.pysatochip
- python39Packages.pyscard
- yubikey-manager
- yubikey-manager-qt

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyscard/default.nix:36:5:
```
   |
36 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 139231` at 7c47e9dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- electrum
- electrum-ltc

  13 packages built successfully:

- electron-cash
- gen-oath-safe
- python38Packages.btchip
- python38Packages.emv
- python38Packages.pysatochip
- python38Packages.pyscard
- python39Packages.btchip
- python39Packages.emv
- python39Packages.pysatochip
- python39Packages.pyscard
- yubikey-manager
- yubikey-manager-qt
- yubioath-desktop

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyscard/default.nix:36:5:
```
   |
36 |     license = licenses.lgpl21;
   |     ^
```
