From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exif: 0.6.21 -> 0.6.22
Date: Sat, 24 Apr 2021 09:33:44 +0000
Message-ID: <120503.c826064947@nixpkgs.nixlore.dev>
In-Reply-To: <120503@nixpkgs.nixlore.dev>
References: <120503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120503#issuecomment-826064947
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120503` at 73a1914b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- exif
- recoverjpeg

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/graphics/exif/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/exif/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 120503` at 73a1914b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- exif
- recoverjpeg
