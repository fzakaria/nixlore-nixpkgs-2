From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: twemoji-color-font: Use release tarball font instead of building from source to reduce build times?
Date: Sat, 12 Sep 2020 23:37:43 +0000
Message-ID: <97871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97871
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `twemoji-color-font` takes a long time to build the individual glyphs using [e.g. 1.5 hours on Hydra](https://hydra.nixos.org/build/126808851).

See also https://github.com/eosrei/twemoji-color-font/issues/83.

Other distros simply use the release tarball (e.g. AUR [here](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ttf-twemoji-color&id=d1258f544f6d4ed653748a15181fb47e0c1cfa48)) which already has the resulting 13 MB `.ttf` file prebuilt.

Should we do this as well, given that it's a font?

CC maintainer: @fgaz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97871
