From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkbcomp: 1.4.4 -> 1.4.5
Date: Thu, 18 Mar 2021 04:16:46 +0000
Message-ID: <116699.c801609272@nixpkgs.nixlore.dev>
In-Reply-To: <116699@nixpkgs.nixlore.dev>
References: <116699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116699#issuecomment-801609272
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116699` at 8d351c01 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  49 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.discover
- libsForQt512.kde-cli-tools
- libsForQt512.kdeplasma-addons
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kwin
- ...

  1 package failed to build (new failures):

- xorg.xf86videoopenchrome <https://gist.github.com/59276cd61184b1cd518316879e615f27>

  325 packages skipped due to time constraints:

- adapta-gtk-theme
- akira-unstable
- almanah
- amtk
- apostrophe
- autokey
- autotiling
- balsa
- blueberry
- bottles
- ...

  59 packages built successfully:

- bamf <https://gist.github.com/6dba2ae2fad41c86a7585cc5d3df5567>
- bonzomatic <https://gist.github.com/1d8736617edfd745c49334ab01141238>
- cage <https://gist.github.com/65d4f0cc7490e225fc6437671b709665>
- dwl <https://gist.github.com/af595d9d3f78c4985ad383f9301716fe>
- frame <https://gist.github.com/b1da17135a94aa8add61b824385bbe23>
- gjs <https://gist.github.com/8d59a5df67d88eb03b874ec27d212c88> (gnome3.gjs)
- gnome3.gdm <https://gist.github.com/ce2a5ff68688c29ab234568e8d992c0a>
- gtksourceview <https://gist.github.com/1b5a5039c7e33908d934b3f05c074dce> (gnome3.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- libdazzle <https://gist.github.com/a586cdcfe89f29b011f60ed95be36997> (gnome3.libdazzle)
- libgnomekbd <https://gist.github.com/a2f7663f0a6c250eefadd622394b36e6> (gnome3.libgnomekbd)
- grail <https://gist.github.com/8b4e850099139f352854f98f28ee0077>
- libxklavier <https://gist.github.com/bb16268ac79e54705216f682b7070a80>
- lightdm <https://gist.github.com/95b5d929528ce9d5338ae60e0310acbb>
- mate.libmatekbd <https://gist.github.com/0c91824794058c08a61fb1b05261bbd8>
- pantheon.elementary-dock <https://gist.github.com/c459aeafcd99544cec1cb2b9fb41c1d0>
- python38Packages.ewmh <https://gist.github.com/83607a64617d2d3d307cf74469469e46>
- python38Packages.xlib <https://gist.github.com/32280cb80e57ac7b3fd811c620460654>
- python38Packages.xvfbwrapper <https://gist.github.com/82420ca3c949c2fe32b7f424b0dec1ac>
- sysprof <https://gist.github.com/884dbb29b8bb1f8ad214e554e9c46de9>
- xdummy
- xf86_input_wacom <https://gist.github.com/e6121ea81cb27c6aff7f7f16c1c62d52>
- xf86_video_nested <https://gist.github.com/0ec041f92d3c42871c74ea3736868d9b>
- xorg.xf86inputevdev <https://gist.github.com/e00af87ba7df50cd944695fa373e0612>
- xorg.xf86inputjoystick <https://gist.github.com/73c2b240b7f81a6641a95ebbfda5a55a>
- xorg.xf86inputkeyboard <https://gist.github.com/4516b8c518f85980af6d0c7a6c751658>
- xorg.xf86inputlibinput <https://gist.github.com/6f7c76b032d5286855051f044f98aa3e>
- xorg.xf86inputmouse <https://gist.github.com/407a11c3f8b58426f1d7bea67f8e0d36>
- xorg.xf86inputsynaptics <https://gist.github.com/11dcd4c5c71bb36d7f5c03ead35930b8>
- xorg.xf86inputvmmouse <https://gist.github.com/54dbe002d6c939e5ba9eeb4989acc642>
- xorg.xf86inputvoid <https://gist.github.com/e9a71896c8760f26cc17f890f4e47373>
- xorg.xf86videoapm <https://gist.github.com/15697339c3aac39f33160518ac039d87>
- xorg.xf86videoast <https://gist.github.com/e65f406a0a17e822206edcd0a8382e3f>
- xorg.xf86videochips <https://gist.github.com/007d56db6dcb3bf6715d6f881e9a4564>
- xorg.xf86videocirrus <https://gist.github.com/5305eeea61426193824eb40e6b803971>
- xorg.xf86videodummy <https://gist.github.com/e533b5cf21094df6d14ae87c2e3efe6c>
- xorg.xf86videofbdev <https://gist.github.com/8e6b2caf7eb6376d33078020f46d37a2>
- xorg.xf86videoglint <https://gist.github.com/fef5b9e4298e7b0cdfbc51b090d1f102>
- xorg.xf86videoi740 <https://gist.github.com/f1ded926a53b2a5ae559e4531ec19228>
- xorg.xf86videomga <https://gist.github.com/44978efd6207f3b1ea904eeb340b360a>
- xorg.xf86videoneomagic <https://gist.github.com/16a179dae65a68bf8e766256f63ab285>
- xorg.xf86videonv <https://gist.github.com/03f0da1566837ccd6ed73e68fe1f2d38>
- xorg.xf86videoomap <https://gist.github.com/dd8d761c33149c449ec4f7ac36a93681>
- xorg.xf86videor128 <https://gist.github.com/a21043668bc94832ad782b9fe2f35b94>
- xorg.xf86videorendition <https://gist.github.com/5696bce6e247bfe853aa395514b67f81>
- xorg.xf86videosiliconmotion <https://gist.github.com/36708424fea4d2796a5c236c4eee7075>
- xorg.xf86videosisusb <https://gist.github.com/85f28ca0b14969210e9421232e83f7d6>
- xorg.xf86videosuncg6 <https://gist.github.com/8d0e8cf1149ac2d6fd665c5aad5b8ae0>
- xorg.xf86videosunffb <https://gist.github.com/f589c25c1d0203c467813d2d4219ffa7>
- xorg.xf86videosunleo <https://gist.github.com/0e83cd549468dcd66969880099c623d2>
- xorg.xf86videotdfx <https://gist.github.com/677360d4e5abd71b2f62eb91e454646a>
- xorg.xf86videotrident <https://gist.github.com/2e12f130295efc48090effebadcea603>
- xorg.xf86videovboxvideo <https://gist.github.com/7ab7a7c38a969aa943cd14ec3a14bce0>
- xorg.xf86videovesa <https://gist.github.com/52d2745ba70c365b7a4f38a3d53896b3>
- xorg.xf86videoxgi <https://gist.github.com/fb67b85f197bcb58822454c73e064ae0>
- xorg.xinit <https://gist.github.com/ffb5b57bc66ba42d3c851fffaf346f6a>
- xorg.xkbcomp <https://gist.github.com/20b2119860333934acd0106abeffb738>
- xorg.xorgserver <https://gist.github.com/f51028c6784ddc184b0c53fdf74db790>
- xvfb_run <https://gist.github.com/ad28910696075b38fdc836e1021e396f>
- xwayland <https://gist.github.com/9f0d4e7b9fd85596a043cc9033708fe5>

  48 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1716:5:
```
     |
1716 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1781:5:
```
     |
1781 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1807:5:
```
     |
1807 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1833:5:
```
     |
1833 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1859:5:
```
     |
1859 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1872:5:
```
     |
1872 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1885:5:
```
     |
1885 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1898:5:
```
     |
1898 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1937:5:
```
     |
1937 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:1963:5:
```
     |
1963 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2002:5:
```
     |
2002 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2015:5:
```
     |
2015 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2054:5:
```
     |
2054 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2080:5:
```
     |
2080 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2106:5:
```
     |
2106 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2119:5:
```
     |
2119 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2184:5:
```
     |
2184 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2197:5:
```
     |
2197 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2210:5:
```
     |
2210 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2223:5:
```
     |
2223 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2236:5:
```
     |
2236 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2262:5:
```
     |
2262 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2288:5:
```
     |
2288 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/servers/x11/xorg/default.nix:2301:5:
```
     |
2301 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1716:5:
```
     |
1716 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1781:5:
```
     |
1781 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1807:5:
```
     |
1807 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1833:5:
```
     |
1833 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1859:5:
```
     |
1859 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1872:5:
```
     |
1872 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1885:5:
```
     |
1885 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1898:5:
```
     |
1898 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1937:5:
```
     |
1937 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1963:5:
```
     |
1963 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2002:5:
```
     |
2002 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2015:5:
```
     |
2015 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2054:5:
```
     |
2054 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2080:5:
```
     |
2080 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2106:5:
```
     |
2106 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2119:5:
```
     |
2119 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2184:5:
```
     |
2184 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2197:5:
```
     |
2197 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2210:5:
```
     |
2210 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2223:5:
```
     |
2223 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2236:5:
```
     |
2236 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2262:5:
```
     |
2262 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2288:5:
```
     |
2288 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2301:5:
```
     |
2301 |     meta.platforms = lib.platforms.unix;
     |     ^
```
