From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdsoap: 1.10.0 -> 2.0.0
Date: Mon, 26 Jul 2021 06:22:56 +0000
Message-ID: <131495.c886412873@nixpkgs.nixlore.dev>
In-Reply-To: <131495@nixpkgs.nixlore.dev>
References: <131495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131495#issuecomment-886412873
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131495` at 40b02a9f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- libsForQt512.kio-extras

  6 packages built successfully:

- haruna
- libsForQt5.kdsoap (libsForQt515.kdsoap ,plasma5Packages.kdsoap)
- libsForQt5.kio-extras (libsForQt515.kio-extras ,plasma5Packages.kio-extras)
- libsForQt512.kdsoap
- libsForQt514.kdsoap
- libsForQt514.kio-extras

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/kdsoap/default.nix:18:5:
```
   |
18 |     license = with lib.licenses; [ gpl2 gpl3 lgpl21 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/kdsoap/default.nix:18:5:
```
   |
18 |     license = with lib.licenses; [ gpl2 gpl3 lgpl21 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/kdsoap/default.nix:18:5:
```
   |
18 |     license = with lib.licenses; [ gpl2 gpl3 lgpl21 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 131495` at 40b02a9f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- libsForQt512.kio-extras

  2 packages built successfully:

- libsForQt5.kio-extras (libsForQt515.kio-extras ,plasma5Packages.kio-extras)
- libsForQt514.kio-extras
