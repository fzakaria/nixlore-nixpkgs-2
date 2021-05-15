From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taglib-extras: add missing dependency zlib
Date: Sat, 15 May 2021 07:45:37 +0000
Message-ID: <123071.c841617222@nixpkgs.nixlore.dev>
In-Reply-To: <123071@nixpkgs.nixlore.dev>
References: <123071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123071#issuecomment-841617222
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123071` at 281c5413 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cantata
- taglib_extras

--------

Result of `nixpkgs-review pr 123071` at 281c5413 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- amarok (amarok-kf5)
- cantata
- taglib_extras

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/taglib-extras/default.nix:20:5:
```
   |
20 |     license = licenses.lgpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/taglib-extras/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
