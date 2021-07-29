From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] python3Packages.trezor: 0.12.2 -> 0.12.3
Date: Thu, 29 Jul 2021 15:02:28 +0000
Message-ID: <131961.c889221459@nixpkgs.nixlore.dev>
In-Reply-To: <131961@nixpkgs.nixlore.dev>
References: <131961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131961#issuecomment-889221459
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131961` at 0e9aa7d7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- electrum
- electrum-ltc

  9 packages built successfully:

- electron-cash
- keepkey_agent (python38Packages.keepkey_agent)
- python38Packages.keepkey
- trezorctl (python38Packages.trezor)
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.keepkey
- python39Packages.keepkey_agent
- python39Packages.trezor
- python39Packages.trezor_agent

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/trezor/default.nix:81:5:
```
   |
81 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 131961` at 0e9aa7d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- electrum
- electrum-ltc

  9 packages built successfully:

- electron-cash
- keepkey_agent (python38Packages.keepkey_agent)
- python38Packages.keepkey
- trezorctl (python38Packages.trezor)
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.keepkey
- python39Packages.keepkey_agent
- python39Packages.trezor
- python39Packages.trezor_agent

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/trezor/default.nix:81:5:
```
   |
81 |     license = licenses.gpl3;
   |     ^
```
