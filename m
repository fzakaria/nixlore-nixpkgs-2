From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Mon, 13 Sep 2021 12:22:28 +0000
Message-ID: <137512.c918137493@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-918137493
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ make debug
python3 setup.py build  --debug
CC: clang (11, 1)
[61/61] Compiling kitty/gl-wrapper.c ... done
[5/5] Linking kittens/choose/subseq_matcher ... done
iconutil not found, using png2icns (without retina support) to convert the logo
Using icns type 'is32', mask 's8mk' for '/private/tmp/kitty/logo/kitty.iconset/icon_16x16.png'
Using icns type 'il32', mask 'l8mk' for '/private/tmp/kitty/logo/kitty.iconset/icon_32x32.png'
Using icns type 'it32', mask 't8mk' for '/private/tmp/kitty/logo/kitty.iconset/icon_128x128.png'
Using icns type 'ic08' (ARGB) for '/private/tmp/kitty/logo/kitty.iconset/icon_256x256.png'
Using icns type 'ic09' (ARGB) for '/private/tmp/kitty/logo/kitty.iconset/icon_512x512.png'
Saved icns file to kitty/launcher/kitty.app/Contents/Resources/kitty.icns
```
