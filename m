From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.bamboo: 0.6.8 -> 0.6.9
Date: Mon, 01 Mar 2021 08:11:23 +0000
Message-ID: <114730.c787747478@nixpkgs.nixlore.dev>
In-Reply-To: <114730@nixpkgs.nixlore.dev>
References: <114730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114730#issuecomment-787747478
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114730` at 469eb7eb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ibus-engines.bamboo <https://gist.github.com/a3220841e34b01ea476759a36aafc117>

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix:51:5:
```
   |
51 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `gtk3`.
Near pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix:8:3:
```
  |
8 | , gtk3
  |   ^
```
- warning: unused-argument

Unused argument: `ibus`.
Near pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix:7:3:
```
  |
7 | , ibus
  |   ^
```
