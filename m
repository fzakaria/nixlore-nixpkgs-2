From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.internetarchive: 1.9.9 -> 2.0.2
Date: Thu, 08 Apr 2021 06:01:19 +0000
Message-ID: <118779.c815472738@nixpkgs.nixlore.dev>
In-Reply-To: <118779@nixpkgs.nixlore.dev>
References: <118779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118779#issuecomment-815472738
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118779` at bebb2fac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.internetarchive
- python38Packages.tubeup
- python39Packages.internetarchive
- python39Packages.tubeup

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/internetarchive/default.nix:56:5:
```
   |
56 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 118779` at bebb2fac run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.internetarchive
- python38Packages.tubeup
- python39Packages.internetarchive
- python39Packages.tubeup

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/internetarchive/default.nix:56:5:
```
   |
56 |     license = licenses.agpl3;
   |     ^
```
