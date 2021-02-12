From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2020.7 -> 2021.1
Date: Fri, 12 Feb 2021 07:57:50 +0000
Message-ID: <112868.c778040478@nixpkgs.nixlore.dev>
In-Reply-To: <112868@nixpkgs.nixlore.dev>
References: <112868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112868#issuecomment-778040478
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112868` at 746d1c42 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mullvad-vpn <https://gist.github.com/b2e25cffced7bbba3be546a9945e7425>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mullvad-vpn/default.nix:87:5:
```
   |
87 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/networking/mullvad-vpn/default.nix:1:16:
```
  |
1 | { stdenv, lib, makeWrapper, fetchurl, dpkg
  |                ^
```
