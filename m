From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg/generate-expr-from-tarballs.pl: enable strictDeps
Date: Sun, 08 May 2022 15:15:05 +0000
Message-ID: <172064.c1120436482@nixpkgs.nixlore.dev>
In-Reply-To: <172064@nixpkgs.nixlore.dev>
References: <172064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172064#issuecomment-1120436482
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/artturin/.cache/nixpkgs-review/pr-172064-1/build.nix
error: builder for '/nix/store/gcn62dmxqrbg6bcx4kh2r3smw40ycs8n-font-adobe-utopia-75dpi-1.0.4.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/gcn62dmxqrbg6bcx4kh2r3smw40ycs8n-font-adobe-utopia-75dpi-1.0.4.drv'.
error: builder for '/nix/store/p6xh5ysz0as99ykpc1yqxmhs85zv3m2v-font-adobe-utopia-100dpi-1.0.4.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/p6xh5ysz0as99ykpc1yqxmhs85zv3m2v-font-adobe-utopia-100dpi-1.0.4.drv'.
error: builder for '/nix/store/r0vdbxrfzr57xz55vy57dv99nsj6d3mn-font-bh-lucidatypewriter-100dpi-1.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/r0vdbxrfzr57xz55vy57dv99nsj6d3mn-font-bh-lucidatypewriter-100dpi-1.0.3.drv'.
error: builder for '/nix/store/m08yak4did7kach203zqw5cg374c72y2-font-bh-lucidatypewriter-75dpi-1.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/m08yak4did7kach203zqw5cg374c72y2-font-bh-lucidatypewriter-75dpi-1.0.3.drv'.
error: builder for '/nix/store/b7jilbcv7y9vhadi67yjbwhpdfv445fc-font-bh-100dpi-1.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/b7jilbcv7y9vhadi67yjbwhpdfv445fc-font-bh-100dpi-1.0.3.drv'.
error: builder for '/nix/store/j24184px76bk8ifs30yxs75qqm0dkbsn-font-bh-75dpi-1.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/j24184px76bk8ifs30yxs75qqm0dkbsn-font-bh-75dpi-1.0.3.drv'.
error: builder for '/nix/store/cxvrnncx6f5fddk6vvj4wnqkkbcs1417-font-adobe-100dpi-1.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/cxvrnncx6f5fddk6vvj4wnqkkbcs1417-font-adobe-100dpi-1.0.3.drv'.
error: builder for '/nix/store/6gy0n723sfcyakyz3wcix7bs072idkzn-font-adobe-75dpi-1.0.3.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/6gy0n723sfcyakyz3wcix7bs072idkzn-font-adobe-75dpi-1.0.3.drv'.
error: builder for '/nix/store/h8izjfqmzs6bc8ai4akkpgbsqkjgc9mh-font-schumacher-misc-1.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/h8izjfqmzs6bc8ai4akkpgbsqkjgc9mh-font-schumacher-misc-1.1.2.drv'.
error: builder for '/nix/store/afara46zkpnrp09w4d1ggqnaspicccg3-font-misc-misc-1.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (fontutil) were not met:
       >
       > No package 'fontutil' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MAPS_CFLAGS
       > and MAPS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/afara46zkpnrp09w4d1ggqnaspicccg3-font-misc-misc-1.1.2.drv'.
error: builder for '/nix/store/s9zpjlw1sxvwwpmv8m932004rffp9k3z-encodings-1.0.5.drv' failed with exit code 1;
       last 10 log lines:
       > checking if gcc supports -pedantic... yes
       > checking if gcc supports -Werror... yes
       > checking if gcc supports -Werror=attributes... yes
       > Package xorg-macros was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `xorg-macros.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'xorg-macros' found
       > checking whether make supports nested variables... (cached) yes
       > checking for mkfontscale... no
       > configure: error: mkfontscale is required to build encodings.
       For full logs, run 'nix log /nix/store/s9zpjlw1sxvwwpmv8m932004rffp9k3z-encodings-1.0.5.drv'.
error: builder for '/nix/store/5hpbhv2xgvcfmp2y92wd0a68m292q83g-xcursor-themes-1.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > checking if gcc supports -Werror... yes
       > checking if gcc supports -Werror=attributes... yes
       > Package xorg-macros was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `xorg-macros.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'xorg-macros' found
       > checking whether make supports nested variables... (cached) yes
       > checking whether ln -s works... yes
       > checking for xcursorgen... no
       > configure: error: xcursorgen is required to build these cursors.
       For full logs, run 'nix log /nix/store/5hpbhv2xgvcfmp2y92wd0a68m292q83g-xcursor-themes-1.0.6.drv'.
[22/135/226 built (12 failed), 0.0 MiB DL] building libXaw3d-1.6.3 (configurePhase): checking for inttypes[2/177/226 built (12 failed), 0.0 MiB DL] building clang-11.1.0 (buildPhase): [ 92%] Building CXX object t[
2/177/226 built (12 failed), 0.0 MiB DL] building clang-11.1.0 (buildPhase): [ 92%] Building CXX object t
error: builder for '/nix/store/1p554gvkv8kmg8p517cz4vil939grx53-xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268.drv' failed with exit code 1;
       last 10 log lines:
       > autoreconf: Entering directory '.'
       > autoreconf: configure.ac: not using Gettext
       > autoreconf: running: aclocal --force -I m4
       > configure.ac:54: error: must install xorg-server macros before running autoconf/autogen
       >            Hint: either install from source, https://gitlab.freedesktop.org/xorg/xserver.git or,
       >            depending on your distribution, try package 'xserver-xorg-dev' or 'xorg-x11-server-devel'
       > configure.ac:54: the top level
       > autom4te: error: /nix/store/1r17xmm9hda5vg6b9kmyjb2ffqkk5jw6-gnum4-1.4.19/bin/m4 failed with exit status: 1
       > aclocal: error: /nix/store/i83sasj6idfgaz1gn83w5gza1bznbmia-autoconf-2.71/bin/autom4te failed with exit status: 1
       > autoreconf: error: aclocal failed with exit status: 1
       For full logs, run 'nix log /nix/store/1p554gvkv8kmg8p517cz4vil939grx53-xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268.drv'.
error: builder for '/nix/store/drj24r9mrvh892qgjmgh4q9v3iwpwps1-xf86-video-intel-2021-01-15.drv' failed with exit code 1;
       last 10 log lines:
       > autoreconf: Entering directory '.'
       > autoreconf: configure.ac: not using Gettext
       > autoreconf: running: aclocal --force -I m4
       > configure.ac:55: error: must install xorg-server macros before running autoconf/autogen.
       >   Hint: either install from source, git://anongit.freedesktop.org/xorg/xserver or,
       >   depending on your distribution, try package 'xserver-xorg-dev' or 'xorg-x11-server-devel'
       > configure.ac:55: the top level
       > autom4te: error: /nix/store/1r17xmm9hda5vg6b9kmyjb2ffqkk5jw6-gnum4-1.4.19/bin/m4 failed with exit status: 1
       > aclocal: error: /nix/store/i83sasj6idfgaz1gn83w5gza1bznbmia-autoconf-2.71/bin/autom4te failed with exit status: 1
       > autoreconf: error: aclocal failed with exit status: 1
       For full logs, run 'nix log /nix/store/drj24r9mrvh892qgjmgh4q9v3iwpwps1-xf86-video-intel-2021-01-15.drv'.
error: builder for '/nix/store/9q5pib25sffjny47hi9z97w6n01p9wkn-xf86-video-glint-1.2.9.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from glint_dga.c:32:
       > glint.h:42:10: fatal error: xf86RamDac.h: No such file or directory
       >    42 | #include "xf86RamDac.h"
       >       |          ^~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:525: glint_dga.lo] Error 1
       > make[2]: Leaving directory '/build/xf86-video-glint-1.2.9/src'
       > make[1]: *** [Makefile:443: all-recursive] Error 1
       > make[1]: Leaving directory '/build/xf86-video-glint-1.2.9'
       > make: *** [Makefile:375: all] Error 2
       For full logs, run 'nix log /nix/store/9q5pib25sffjny47hi9z97w6n01p9wkn-xf86-video-glint-1.2.9.drv'.
error: builder for '/nix/store/gpficsm5xl9hb85hckrficv6w0jbhj4n-xf86-video-suncg6-1.1.2.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from cg6_cursor.c:31:
       > cg6.h:29:10: fatal error: xf86RamDac.h: No such file or directory
       >    29 | #include "xf86RamDac.h"
       >       |          ^~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:424: cg6_cursor.lo] Error 1
       > make[2]: Leaving directory '/build/xf86-video-suncg6-1.1.2/src'
       > make[1]: *** [Makefile:377: all-recursive] Error 1
       > make[1]: Leaving directory '/build/xf86-video-suncg6-1.1.2'
       > make: *** [Makefile:308: all] Error 2
       For full logs, run 'nix log /nix/store/gpficsm5xl9hb85hckrficv6w0jbhj4n-xf86-video-suncg6-1.1.2.drv'.
error: builder for '/nix/store/2xr35jchbw7vrmaxbayi2xifb52yi9n4-xf86-video-sunleo-1.2.2.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from leo_accel.c:39:
       > leo.h:29:10: fatal error: xf86RamDac.h: No such file or directory
       >    29 | #include "xf86RamDac.h"
       >       |          ^~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:483: leo_accel.lo] Error 1
       > make[2]: Leaving directory '/build/xf86-video-sunleo-1.2.2/src'
       > make[1]: *** [Makefile:438: all-recursive] Error 1
       > make[1]: Leaving directory '/build/xf86-video-sunleo-1.2.2'
       > make: *** [Makefile:370: all] Error 2
       For full logs, run 'nix log /nix/store/2xr35jchbw7vrmaxbayi2xifb52yi9n4-xf86-video-sunleo-1.2.2.drv'.
error: builder for '/nix/store/fzi7svavlb2nrw77r6vgbw44y6n26j9f-xf86-video-sunffb-1.2.2.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from ffb_accel.c:39:
       > ffb.h:33:10: fatal error: xf86RamDac.h: No such file or directory
       >    33 | #include "xf86RamDac.h"
       >       |          ^~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:462: ffb_accel.lo] Error 1
       > make[2]: Leaving directory '/build/xf86-video-sunffb-1.2.2/src'
       > make[1]: *** [Makefile:382: all-recursive] Error 1
       > make[1]: Leaving directory '/build/xf86-video-sunffb-1.2.2'
       > make: *** [Makefile:313: all] Error 2
       For full logs, run 'nix log /nix/store/fzi7svavlb2nrw77r6vgbw44y6n26j9f-xf86-video-sunffb-1.2.2.drv'.
error: builder for '/nix/store/wzgz9i1hgszvz7r7s05d0gncwfn1vajk-xf86-video-trident-1.3.8.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from blade_accel.c:38:
       > trident.h:41:10: fatal error: xf86RamDac.h: No such file or directory
       >    41 | #include "xf86RamDac.h"
       >       |          ^~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [Makefile:523: blade_accel.lo] Error 1
       > make[2]: Leaving directory '/build/xf86-video-trident-1.3.8/src'
       > make[1]: *** [Makefile:442: all-recursive] Error 1
       > make[1]: Leaving directory '/build/xf86-video-trident-1.3.8'
       > make: *** [Makefile:374: all] Error 2
       For full logs, run 'nix log /nix/store/wzgz9i1hgszvz7r7s05d0gncwfn1vajk-xf86-video-trident-1.3.8.drv'.
error: builder for '/nix/store/kvnbymcqq7dnz8yfsk26bcg3f05yxvb8-xf86-video-ati-5eba006e4129e8015b822f9e1d2f1e613e252cda.drv' failed with exit code 2;
       last 10 log lines:
       > checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
       > checking whether -lc should be explicitly linked in... no
       > checking dynamic linker characteristics... GNU/Linux ld.so
       > checking how to hardcode library paths into programs... immediate
       > checking whether stripping libraries is possible... yes
       > checking if libtool supports shared libraries... yes
       > checking whether to build shared libraries... yes
       > checking whether to build static libraries... no
       > ./configure: line 19596: syntax error near unexpected token `RANDR,'
       > ./configure: line 19596: `XORG_DRIVER_CHECK_EXT(RANDR, randrproto)'
       For full logs, run 'nix log /nix/store/kvnbymcqq7dnz8yfsk26bcg3f05yxvb8-xf86-video-ati-5eba006e4129e8015b822f9e1d2f1e613e252cda.drv'.
error: 20 dependencies of derivation '/nix/store/f4lfh258sfqcvybl92cl5q31q289gma6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j4pa462x3nmfsalxmi457hhgw2kwmf86-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/172064

11 packages marked as broken and skipped:
xorg.xf86videoark xorg.xf86videogeode xorg.xf86videoglide xorg.xf86videoi128 xorg.xf86videonewport xorg.xf86videos3virge xorg.xf86videosavage xorg.xf86videotga xorg.xf86videov4l xorg.xf86videovoodoo xorg.xf86video
wsfb

20 packages failed to build:
xorg.encodings xorg.fontadobe100dpi xorg.fontadobe75dpi xorg.fontadobeutopia100dpi xorg.fontadobeutopia75dpi xorg.fontbh100dpi xorg.fontbh75dpi xorg.fontbhlucidatypewriter100dpi xorg.fontbhlucidatypewriter75dpi xo
rg.fontmiscmisc xorg.fontschumachermisc xorg.xcursorthemes xorg.xf86videoati xorg.xf86videoglint xorg.xf86videointel xorg.xf86videonouveau xorg.xf86videosuncg6 xorg.xf86videosunffb xorg.xf86videosunleo xorg.xf86vi
deotrident

187 packages built:
xorg-rgb xorg.appres xorg.bdftopcf xorg.bitmap xorg.editres xorg.fontadobeutopiatype1 xorg.fontalias xorg.fontarabicmisc xorg.fontbhttf xorg.fontbhtype1 xorg.fontbitstream100dpi xorg.fontbitstream75dpi xorg.fontbi
tstreamtype1 xorg.fontcronyxcyrillic xorg.fontcursormisc xorg.fontdaewoomisc xorg.fontdecmisc xorg.fontibmtype1 xorg.fontisasmisc xorg.fontjismisc xorg.fontmicromisc xorg.fontmisccyrillic xorg.fontmiscethiopic xor
g.fontmiscmeltho xorg.fontmuttmisc xorg.fontscreencyrillic xorg.fontsonymisc xorg.fontsunmisc xorg.fonttosfnt xorg.fontutil xorg.fontwinitzkicyrillic xorg.fontxfree86type1 xorg.gccmakedep xorg.iceauth xorg.ico xor
g.imake xorg.libFS xorg.libICE xorg.libSM xorg.libWindowsWM xorg.libX11 xorg.libXScrnSaver xorg.libXTrap xorg.libXau xorg.libXaw xorg.libXaw3d xorg.libXcomposite xorg.libXcursor xorg.libXdamage xorg.libXdmcp xorg.
libXext xorg.libXfixes xorg.libXfont xorg.libXfont2 xorg.libXft xorg.libXi xorg.libXinerama xorg.libXmu xorg.libXp xorg.libXpm xorg.libXpresent xorg.libXrandr xorg.libXrender xorg.libXres xorg.libXt xorg.libXtst x
org.libXv xorg.libXvMC xorg.libXxf86dga xorg.libXxf86misc xorg.libXxf86vm xorg.libdmx xorg.libfontenc xorg.libpciaccess xorg.libpthreadstubs xorg.libxcb xorg.libxcvt xorg.libxkbfile xorg.libxshmfence xorg.listres
xorg.lndir xorg.luit xorg.makedepend xorg.mkfontdir xorg.oclock xorg.sessreg xorg.setxkbmap xorg.smproxy xorg.transset xorg.twm xorg.utilmacros xorg.viewres xorg.x11perf xorg.xauth xorg.xbacklight xorg.xbitmaps xo
rg.xcalc xorg.xcbproto xorg.xcbutil xorg.xcbutilerrors xorg.xcbutilimage xorg.xcbutilkeysyms xorg.xcbutilrenderutil xorg.xcbutilwm xorg.xclock xorg.xcmsdb xorg.xconsole xorg.xcursorgen xorg.xdm xorg.xdpyinfo xorg.
xdriinfo xorg.xev xorg.xeyes xorg.xf86inputevdev xorg.xf86inputjoystick xorg.xf86inputkeyboard xorg.xf86inputlibinput xorg.xf86inputmouse xorg.xf86inputsynaptics xorg.xf86inputvmmouse xorg.xf86inputvoid xorg.xf86v
ideoamdgpu xorg.xf86videoapm xorg.xf86videoast xorg.xf86videochips xorg.xf86videocirrus xorg.xf86videodummy xorg.xf86videofbdev xorg.xf86videoi740 xorg.xf86videomga xorg.xf86videoneomagic xorg.xf86videonv xorg.xf8
6videoomap xorg.xf86videoopenchrome xorg.xf86videoqxl xorg.xf86videor128 xorg.xf86videorendition xorg.xf86videosiliconmotion xorg.xf86videosis xorg.xf86videosisusb xorg.xf86videotdfx xorg.xf86videovboxvideo xorg.x
f86videovesa xorg.xf86videovmware xorg.xf86videoxgi xorg.xfd xorg.xfontsel xorg.xfs xorg.xfsinfo xorg.xgamma xorg.xgc xorg.xhost xorg.xinit xorg.xinput xorg.xkbcomp xorg.xkbevd xorg.xkbprint xorg.xkbutils xorg.xki
ll xorg.xload xorg.xlsatoms xorg.xlsclients xorg.xmag xorg.xmessage xorg.xmodmap xorg.xmore xorg.xorgcffiles xorg.xorgdocs xorg.xorgproto xorg.xorgserver xorg.xorgsgmldoctools xorg.xpr xorg.xprop xorg.xrandr xorg.
xrdb xorg.xrefresh xorg.xset xorg.xsetroot xorg.xsm xorg.xstdcmap xorg.xtrans xorg.xtrap xorg.xvinfo xorg.xwd xorg.xwininfo xorg.xwud xorg_sys_opengl

$ nix-shell /home/artturin/.cache/nixpkgs-review/pr-172064-1/shell.nix
this derivation will be built:
  /nix/store/6f0b9s7zg00x249rxxxm7ppcyw2260md-env.drv
building '/nix/store/6f0b9s7zg00x249rxxxm7ppcyw2260md-env.drv'...
warning: collision between `/nix/store/wyy7pqcfm2gf3i8lwc2vn9x3afbldj2i-font-bh-type1-1.0.3/lib/X11/fonts/Type1/fonts.dir' and `/nix/store/linf2vjssbsrlskwl93p6xszlg88n3f0-font-adobe-utopia-type1-1.0.4/lib/X11/fon
ts/Type1/fonts.dir'
warning: collision between `/nix/store/wyy7pqcfm2gf3i8lwc2vn9x3afbldj2i-font-bh-type1-1.0.3/lib/X11/fonts/Type1/fonts.scale' and `/nix/store/linf2vjssbsrlskwl93p6xszlg88n3f0-font-adobe-utopia-type1-1.0.4/lib/X11/f
onts/Type1/fonts.scale'
warning: collision between `/nix/store/qnn4q8yv9b70j83jnj0hy7zw45wl1qqv-font-bitstream-type1-1.0.3/lib/X11/fonts/Type1/fonts.scale' and `/nix/store/linf2vjssbsrlskwl93p6xszlg88n3f0-font-adobe-utopia-type1-1.0.4/li
b/X11/fonts/Type1/fonts.scale'
warning: collision between `/nix/store/qnn4q8yv9b70j83jnj0hy7zw45wl1qqv-font-bitstream-type1-1.0.3/lib/X11/fonts/Type1/fonts.dir' and `/nix/store/linf2vjssbsrlskwl93p6xszlg88n3f0-font-adobe-utopia-type1-1.0.4/lib/
X11/fonts/Type1/fonts.dir'
warning: collision between `/nix/store/j3lg6vgr2xgjx6q1isgjlf9axfm960l8-font-cursor-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/mi
sc/fonts.dir'
warning: collision between `/nix/store/3nfqc8ml6wqf4xrrh6nvc3bi1daa3kpg-font-daewoo-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/mi
sc/fonts.dir'
warning: collision between `/nix/store/4i89f63r0id3cl1j1h1h7w0hlaz9brax-font-dec-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/misc/
fonts.dir'
warning: collision between `/nix/store/f26ryibpha1mmpwg0gw8ikvnxkli1r51-font-ibm-type1-1.0.3/lib/X11/fonts/Type1/fonts.dir' and `/nix/store/linf2vjssbsrlskwl93p6xszlg88n3f0-font-adobe-utopia-type1-1.0.4/lib/X11/fo
nts/Type1/fonts.dir'
warning: collision between `/nix/store/f26ryibpha1mmpwg0gw8ikvnxkli1r51-font-ibm-type1-1.0.3/lib/X11/fonts/Type1/fonts.scale' and `/nix/store/linf2vjssbsrlskwl93p6xszlg88n3f0-font-adobe-utopia-type1-1.0.4/lib/X11/
fonts/Type1/fonts.scale'
warning: collision between `/nix/store/12jrdlwiyzmghf7v59pqlqxgrxyi6nr0-font-isas-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/misc
/fonts.dir'
warning: collision between `/nix/store/qnyxl7igk07da8kkalavv1vw10mma18s-font-jis-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/misc/
fonts.dir'
warning: collision between `/nix/store/c0m9l1vbb531wbgpdr0rcqzhdhdgk1d5-font-micro-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/mis
c/fonts.dir'
warning: collision between `/nix/store/qdxvqrx2drz7zj3zzf7g0bji726ckws0-font-misc-cyrillic-1.0.3/lib/X11/fonts/cyrillic/fonts.dir' and `/nix/store/c4ydwnm8ly2f56wl5gfjgmj62bbdfi9j-font-cronyx-cyrillic-1.0.3/lib/X1
1/fonts/cyrillic/fonts.dir'
warning: collision between `/nix/store/28wkfj3d56i6g9lnjss9q2j8p8199nz6-font-misc-ethiopic-1.0.3/lib/X11/fonts/TTF/fonts.dir' and `/nix/store/hmivcq9vksss6pvvk6w6qn7cicjfclk8-font-bh-ttf-1.0.3/lib/X11/fonts/TTF/fo
nts.dir'
warning: collision between `/nix/store/28wkfj3d56i6g9lnjss9q2j8p8199nz6-font-misc-ethiopic-1.0.3/lib/X11/fonts/TTF/fonts.scale' and `/nix/store/hmivcq9vksss6pvvk6w6qn7cicjfclk8-font-bh-ttf-1.0.3/lib/X11/fonts/TTF/
fonts.scale'
warning: collision between `/nix/store/qc92xjcdlvql1ni27nvl34pibvmrnn98-font-misc-meltho-1.0.3/lib/X11/fonts/OTF/fonts.scale' and `/nix/store/28wkfj3d56i6g9lnjss9q2j8p8199nz6-font-misc-ethiopic-1.0.3/lib/X11/fonts
/OTF/fonts.scale'
warning: collision between `/nix/store/qc92xjcdlvql1ni27nvl34pibvmrnn98-font-misc-meltho-1.0.3/lib/X11/fonts/OTF/fonts.dir' and `/nix/store/28wkfj3d56i6g9lnjss9q2j8p8199nz6-font-misc-ethiopic-1.0.3/lib/X11/fonts/O
TF/fonts.dir'
warning: collision between `/nix/store/4gv88kml9yz1wp877z25868jkc9nsvcs-font-mutt-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/misc
/fonts.dir'
warning: collision between `/nix/store/ijmf3ny8lk9v5w75799nimqzm4igxy93-font-screen-cyrillic-1.0.4/lib/X11/fonts/cyrillic/fonts.dir' and `/nix/store/c4ydwnm8ly2f56wl5gfjgmj62bbdfi9j-font-cronyx-cyrillic-1.0.3/lib/
X11/fonts/cyrillic/fonts.dir'
warning: collision between `/nix/store/qcc4k2kkwdrd761gqxy0d0xc6fwzp9il-font-sony-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/misc
/fonts.dir'
warning: collision between `/nix/store/4pg3631x7lw8979aq41fajnamx4y4vak-font-sun-misc-1.0.3/lib/X11/fonts/misc/fonts.dir' and `/nix/store/cp3pdi4rhrwll60g9245gk4w5504fqyn-font-arabic-misc-1.0.3/lib/X11/fonts/misc/
fonts.dir'
warning: collision between `/nix/store/n3nplzk15gkffqv15m98vlds45d2rwid-font-winitzki-cyrillic-1.0.3/lib/X11/fonts/cyrillic/fonts.dir' and `/nix/store/c4ydwnm8ly2f56wl5gfjgmj62bbdfi9j-font-cronyx-cyrillic-1.0.3/li
b/X11/fonts/cyrillic/fonts.dir'
warning: collision between `/nix/store/p9nigwjcivvqgvvgqrnfhz9wc6sp6zg1-font-xfree86-type1-1.0.4/lib/X11/fonts/Type1/fonts.scale' and `/nix/store/linf2vjssbsrlskwl93p6xszlg88n3f0-font-adobe-utopia-type1-1.0.4/lib/
X11/fonts/Type1/fonts.scale'
warning: collision between `/nix/store/p9nigwjcivvqgvvgqrnfhz9wc6sp6zg1-font-xfree86-type1-1.0.4/lib/X11/fonts/Type1/fonts.dir' and `/nix/store/linf2vjssbsrlskwl93p6xszlg88n3f0-font-adobe-utopia-type1-1.0.4/lib/X1
1/fonts/Type1/fonts.dir'
warning: creating dangling symlink `/nix/store/n1i42x8nqfc538a1jvanf73s9wg4q642-env//lib/libnvidia-tls.so.1' -> `/nix/store/1g07g3h1kxq6m9nj8i7svbr4081iinf3-xorg-sys-opengl-3/lib/libnvidia-tls.so.1' -> `/usr/lib/t
ls/libnvidia-tls.so.1'
warning: creating dangling symlink `/nix/store/n1i42x8nqfc538a1jvanf73s9wg4q642-env//lib/libGLU.so.1' -> `/nix/store/1g07g3h1kxq6m9nj8i7svbr4081iinf3-xorg-sys-opengl-3/lib/libGLU.so.1' -> `/usr/lib/libGLU.so.1'
warning: creating dangling symlink `/nix/store/n1i42x8nqfc538a1jvanf73s9wg4q642-env//lib/libGL.so.1' -> `/nix/store/1g07g3h1kxq6m9nj8i7svbr4081iinf3-xorg-sys-opengl-3/lib/libGL.so.1' -> `/usr/lib/libGL.so.1'
warning: creating dangling symlink `/nix/store/n1i42x8nqfc538a1jvanf73s9wg4q642-env//lib/libGLcore.so.1' -> `/nix/store/1g07g3h1kxq6m9nj8i7svbr4081iinf3-xorg-sys-opengl-3/lib/libGLcore.so.1' -> `/usr/lib/libGLcore
.so.1'
created 4844 symlinks in user environment

```
Result of `nixpkgs-review pr 172064` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- xorg.xf86videoark
- xorg.xf86videogeode
- xorg.xf86videoglide
- xorg.xf86videoi128
- xorg.xf86videonewport
- xorg.xf86videos3virge
- xorg.xf86videosavage
- xorg.xf86videotga
- xorg.xf86videov4l
- xorg.xf86videovoodoo
- xorg.xf86videowsfb

  20 packages failed to build:

- xorg.encodings
- xorg.fontadobe100dpi
- xorg.fontadobe75dpi
- xorg.fontadobeutopia100dpi
- xorg.fontadobeutopia75dpi
- xorg.fontbh100dpi
- xorg.fontbh75dpi
- xorg.fontbhlucidatypewriter100dpi
- xorg.fontbhlucidatypewriter75dpi
- xorg.fontmiscmisc
- xorg.fontschumachermisc
- xorg.xcursorthemes
- xorg.xf86videoati
- xorg.xf86videoglint
- xorg.xf86videointel
- xorg.xf86videonouveau
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xf86videotrident

  187 packages built:

- xorg-rgb
- xorg.appres
- xorg.bdftopcf
- xorg.bitmap
- xorg.editres
- xorg.fontadobeutopiatype1
- xorg.fontalias
- xorg.fontarabicmisc
- xorg.fontbhttf
- xorg.fontbhtype1
- xorg.fontbitstream100dpi
- xorg.fontbitstream75dpi
- xorg.fontbitstreamtype1
- xorg.fontcronyxcyrillic
- xorg.fontcursormisc
- xorg.fontdaewoomisc
- xorg.fontdecmisc
- xorg.fontibmtype1
- xorg.fontisasmisc
- xorg.fontjismisc
- xorg.fontmicromisc
- xorg.fontmisccyrillic
- xorg.fontmiscethiopic
- xorg.fontmiscmeltho
- xorg.fontmuttmisc
- xorg.fontscreencyrillic
- xorg.fontsonymisc
- xorg.fontsunmisc
- xorg.fonttosfnt
- xorg.fontutil
- xorg.fontwinitzkicyrillic
- xorg.fontxfree86type1
- xorg.gccmakedep
- xorg.iceauth
- xorg.ico
- xorg.imake
- xorg.libFS
- xorg.libICE
- xorg.libSM
- xorg.libWindowsWM
- xorg.libX11
- xorg.libXScrnSaver
- xorg.libXTrap
- xorg.libXau
- xorg.libXaw
- xorg.libXaw3d
- xorg.libXcomposite
- xorg.libXcursor
- xorg.libXdamage
- xorg.libXdmcp
- xorg.libXext
- xorg.libXfixes
- xorg.libXfont
- xorg.libXfont2
- xorg.libXft
- xorg.libXi
- xorg.libXinerama
- xorg.libXmu
- xorg.libXp
- xorg.libXpm
- xorg.libXpresent
- xorg.libXrandr
- xorg.libXrender
- xorg.libXres
- xorg.libXt
- xorg.libXtst
- xorg.libXv
- xorg.libXvMC
- xorg.libXxf86dga
- xorg.libXxf86misc
- xorg.libXxf86vm
- xorg.libdmx
- xorg.libfontenc
- xorg.libpciaccess
- xorg.libpthreadstubs
- xorg.libxcb
- xorg.libxcvt
- xorg.libxkbfile
- xorg.libxshmfence
- xorg.listres
- xorg.lndir
- xorg.luit
- xorg.makedepend
- xorg.mkfontdir
- xorg.oclock
- xorg.sessreg
- xorg.setxkbmap
- xorg.smproxy
- xorg.transset
- xorg.twm
- xorg.utilmacros
- xorg.viewres
- xorg.x11perf
- xorg.xauth
- xorg.xbacklight
- xorg.xbitmaps
- xorg.xcalc
- xorg.xcbproto
- xorg.xcbutil
- xorg.xcbutilerrors
- xorg.xcbutilimage
- xorg.xcbutilkeysyms
- xorg.xcbutilrenderutil
- xorg.xcbutilwm
- xorg.xclock
- xorg.xcmsdb
- xorg.xconsole
- xorg.xcursorgen
- xorg.xdm
- xorg.xdpyinfo
- xorg.xdriinfo
- xorg.xev
- xorg.xeyes
- xorg.xf86inputevdev
- xorg.xf86inputjoystick
- xorg.xf86inputkeyboard
- xorg.xf86inputlibinput
- xorg.xf86inputmouse
- xorg.xf86inputsynaptics
- xorg.xf86inputvmmouse
- xorg.xf86inputvoid
- xorg.xf86videoamdgpu
- xorg.xf86videoapm
- xorg.xf86videoast
- xorg.xf86videochips
- xorg.xf86videocirrus
- xorg.xf86videodummy
- xorg.xf86videofbdev
- xorg.xf86videoi740
- xorg.xf86videomga
- xorg.xf86videoneomagic
- xorg.xf86videonv
- xorg.xf86videoomap
- xorg.xf86videoopenchrome
- xorg.xf86videoqxl
- xorg.xf86videor128
- xorg.xf86videorendition
- xorg.xf86videosiliconmotion
- xorg.xf86videosis
- xorg.xf86videosisusb
- xorg.xf86videotdfx
- xorg.xf86videovboxvideo
- xorg.xf86videovesa
- xorg.xf86videovmware
- xorg.xf86videoxgi
- xorg.xfd
- xorg.xfontsel
- xorg.xfs
- xorg.xfsinfo
- xorg.xgamma
- xorg.xgc
- xorg.xhost
- xorg.xinit
- xorg.xinput
- xorg.xkbcomp
- xorg.xkbevd
- xorg.xkbprint
- xorg.xkbutils
- xorg.xkill
- xorg.xload
- xorg.xlsatoms
- xorg.xlsclients
- xorg.xmag
- xorg.xmessage
- xorg.xmodmap
- xorg.xmore
- xorg.xorgcffiles
- xorg.xorgdocs
- xorg.xorgproto
- xorg.xorgserver
- xorg.xorgsgmldoctools
- xorg.xpr
- xorg.xprop
- xorg.xrandr
- xorg.xrdb
- xorg.xrefresh
- xorg.xset
- xorg.xsetroot
- xorg.xsm
- xorg.xstdcmap
- xorg.xtrans
- xorg.xtrap
- xorg.xvinfo
- xorg.xwd
- xorg.xwininfo
- xorg.xwud
- xorg_sys_opengl
