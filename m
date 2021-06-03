From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polybar fails to build
Date: Thu, 03 Jun 2021 23:59:26 +0000
Message-ID: <125551.c854259936@nixpkgs.nixlore.dev>
In-Reply-To: <125551@nixpkgs.nixlore.dev>
References: <125551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125551#issuecomment-854259936
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still builds
```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16-zen1, NixOS, 21.11pre293089.1c2986bbb80 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.11pre293089.1c2986bbb80"`
 - channels(user): `"home-manager, master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
log
<pre>`
 nix-build -E "with import <nixpkgs> {}; callPackage ./default.nix { i3Support = true; }"  --check
copying path '/nix/store/rg7g8l8dg78xji7c6n763n5a8wfhqmcj-source' from 'https://cache.nixos.org'...
copying path '/nix/store/8w3yjz0i1vm556biqadw84pg1jy2v04r-xcb-proto-1.14.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k6k48vjmpq7lqyi8ki3xisbps8k5fni3-jsoncpp-1.9.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m1ddw2kw0vvqzvvn0r18fkjx71mniqq7-libXdmcp-1.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/10xhkvf5j61sjxwhp5va2lk64h0nk5d0-libnl-3.5.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/38qflzblfg0j3s9kk5w3l3m8kn9lmaa5-pcre-8.44-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4aasqfa5m1lhrr9j6diw104z834a1vxh-python3.8-Babel-2.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9z09lmvflwg7cbfmjc9mcmhgg0app3h5-python3.8-MarkupSafe-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/16vqaf567fybf9rk14kwgg7z16nin8r5-python3.8-PyStemmer-2.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/a25kn109x2346ia32vvchn78pi9y999i-libnl-3.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b6wgqizc65nyswb3jxbp3i6q7qz1f9wk-python3.8-alabaster-0.7.12' from 'https://cache.nixos.org'...
copying path '/nix/store/m1rfy1bgvq0h6rkhv11x04nmshjxaarx-python3.8-Jinja2-2.11.3' from 'https://cache.nixos.org'...
copying path '/nix/store/r2c7ihi574ljdjxlqb27dkp8rblq8yds-python3.8-imagesize-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cvlvx58xf14zc8xvhl075lrpv3fvw40a-python3.8-snowballstemmer-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y70ybzihyc0dp9d12vi70l7clvrbg19k-python3.8-sphinxcontrib-applehelp-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/p4l0h7fhybr904qj0acxiamcwyrvrmzg-python3.8-sphinxcontrib-devhelp-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/2b3k9g56scz7zym9xsns94rc46x74fw5-python3.8-sphinxcontrib-htmlhelp-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/s5cp4y5k2qkypi255dmbxalzns586y34-python3.8-sphinxcontrib-jsmath-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r7kll4ar0qqb542c7hrpjc3k8a772kwf-python3.8-sphinxcontrib-qthelp-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/hy0z3c26kihnrk9vs1v14m7ig7wbzx5l-python3.8-sphinxcontrib-serializinghtml-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/j275mqhx5a891dnmkrpg1swdyr1nqpv3-remove-references-to' from 'https://cache.nixos.org'...
copying path '/nix/store/h0bp856gs4yv65ry953byj2ysyb5m3vm-xcb-util-cursor-0.1.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/azz4qplaar3vjyy81h3hxyxi8vqbvpvr-python3.8-sphinxcontrib-websupport-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/b8402jw2hxgsqy5iwklr1s34xr3gb4ap-python3.8-sphinx-3.5.4' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/7d66vx5fyjmdkyrjy0529ymkz30q85sf-polybar-3.5.6.drv'...
unpacking sources
unpacking source archive /nix/store/rg7g8l8dg78xji7c6n763n5a8wfhqmcj-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar -DCMAKE_INSTALL_INFODIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/include -DCMAKE_INSTALL_SBINDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6
-- Trying to enable ccache
-- Couldn't locate ccache, disabling ccache...
-- The CXX compiler identification is GNU 10.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could not detect version with git, falling back to built-in version information.
-- Using supported compiler GNU-10.3.0
-- Found PkgConfig: pkg-config (found version "0.29.2")
-- Looking for C++ include pthread.h
-- Looking for C++ include pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Check if compiler accepts -pthread
-- Check if compiler accepts -pthread - yes
-- Found Threads: TRUE
-- Checking for module 'cairo-fc'
--   Found cairo-fc, version 1.16.0
-- Checking for module 'alsa'
--   Found alsa, version 1.2.4
-- Checking for module 'libnl-genl-3.0'
--   Found libnl-genl-3.0, version 3.5.0
-- Checking for module 'xcb-composite'
--   Found xcb-composite, version 1.14
-- Checking for module 'xcb-xkb'
--   Found xcb-xkb, version 1.14
-- Checking for module 'xcb-randr'
--   Found xcb-randr, version 1.14
-- Checking for module 'xcb-randr>=1.12'
--   Found xcb-randr, version 1.14
-- Checking for module 'xcb-xrm'
--   Found xcb-xrm, version 1.3
-- Checking for module 'xcb-cursor'
--   Found xcb-cursor, version 0.1.3
--  Build:
--    Version: 3.5.6
--    Type: Release
--    CXX: /nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin/g++  -Wall -Wextra -Wpedantic -O3 -DNDEBUG
--    LD: /nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin/ld
--  Install Paths:
--    PREFIX:  /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6
--    BINDIR:  /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/bin
--    DATADIR: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share
--    DOCDIR:  /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar
--    MANDIR:  /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/man
--  Targets:
-- [X]   polybar-msg
-- [ ]   testsuite
-- [X]   documentation
--  Module support:
-- [X]   alsa (1.2.4)
-- [ ]   curl
-- [X]   i3
-- [ ]   mpd
-- [X]   network (libnl) (3.5.0)
-- [ ]   pulseaudio
-- [X]   xkeyboard (1.14)
--  X extensions:
-- [X]   xcb-randr (1.14)
-- [X]   xcb-randr (monitor support) (1.14)
-- [X]   xcb-composite (1.14)
-- [X]   xcb-xkb (1.14)
-- [X]   xcb-xrm (1.3)
-- [X]   xcb-cursor (0.1.3)
--  Log options:
-- [X]   Trace logging
-- The C compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Checking for module 'xcb-proto'
--   Found xcb-proto, version 1.14.1
-- Found PythonInterp: /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3 (found suitable version "3.8.9", minimum required is "3.5")
-- XCB[XCB]: Found component XCB
-- Found XCB_XCB: /nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb.so
-- XCB[ICCCM]: Found component ICCCM
-- Found XCB_ICCCM: /nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-icccm.so
-- XCB[EWMH]: Found component EWMH
-- Found XCB_EWMH: /nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-ewmh.so
-- XCB[UTIL]: Found component UTIL
-- Found XCB_UTIL: /nix/store/1ypsww11c48xklnkr42shnvypnsr16sf-xcb-util-0.4.0/lib/libxcb-util.so
-- XCB[IMAGE]: Found component IMAGE
-- Found XCB_IMAGE: /nix/store/lm2miyjnxgrffy5biv705zk6mp8p9gv9-xcb-util-image-0.4.0/lib/libxcb-image.so
-- Found XCB: /nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb.so;/nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-icccm.so;/nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-ewmh.so;/nix/store/1ypsww11c48xklnkr42shnvypnsr16sf-xcb-util-0.4.0/lib/libxcb-util.so;/nix/store/lm2miyjnxgrffy5biv705zk6mp8p9gv9-xcb-util-image-0.4.0/lib/libxcb-image.so
-- Searching for xcbgen with /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3
-- Found xcbgen in /nix/store/8w3yjz0i1vm556biqadw84pg1jy2v04r-xcb-proto-1.14.1/lib/python3.8/site-packages
-- XCB[RANDR]: Found component RANDR
-- Found XCB_RANDR: /nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-randr.so
-- Found XCB: /nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb.so;/nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-icccm.so;/nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-ewmh.so;/nix/store/1ypsww11c48xklnkr42shnvypnsr16sf-xcb-util-0.4.0/lib/libxcb-util.so;/nix/store/lm2miyjnxgrffy5biv705zk6mp8p9gv9-xcb-util-image-0.4.0/lib/libxcb-image.so;/nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-randr.so
-- XCB[COMPOSITE]: Found component COMPOSITE
-- Found XCB_COMPOSITE: /nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-composite.so
-- Found XCB: /nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb.so;/nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-icccm.so;/nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-ewmh.so;/nix/store/1ypsww11c48xklnkr42shnvypnsr16sf-xcb-util-0.4.0/lib/libxcb-util.so;/nix/store/lm2miyjnxgrffy5biv705zk6mp8p9gv9-xcb-util-image-0.4.0/lib/libxcb-image.so;/nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-randr.so;/nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-composite.so
-- XCB[XKB]: Found component XKB
-- Found XCB_XKB: /nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-xkb.so
-- Found XCB: /nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb.so;/nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-icccm.so;/nix/store/c75qy5nfr5h1mzy0i5gwp2q94vbynf2y-xcb-util-wm-0.4.1/lib/libxcb-ewmh.so;/nix/store/1ypsww11c48xklnkr42shnvypnsr16sf-xcb-util-0.4.0/lib/libxcb-util.so;/nix/store/lm2miyjnxgrffy5biv705zk6mp8p9gv9-xcb-util-image-0.4.0/lib/libxcb-image.so;/nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-randr.so;/nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-composite.so;/nix/store/l2lkchcq0kwn56wqzls9vrgg22608vfk-libxcb-1.14/lib/libxcb-xkb.so
-- xpp: including xcb proto composite.xml
-- xpp: including xcb proto randr.xml
-- xpp: including xcb proto xkb.xml
-- xpp: including xcb proto xproto.xml
-- Checking for module 'jsoncpp'
--   Found jsoncpp, version 1.9.4
-- Font not found: fixed:pixelsize=10
-- Font not found: unifont:fontformat=truetype
-- Font not found: siji:pixelsize=10
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j4 -l4 SHELL=/nix/store/a4yw1svqqk4d8lhwinn9xp847zz9gfma-bash-4.4-p23/bin/bash
[  1%] Generating generated-sources/include/xpp/proto/xkb.hpp
Scanning dependencies of target doc_man
Scanning dependencies of target doc_html
[  3%] sphinx-build man: see doc/builder-man.log
[  3%] sphinx-build html: see doc/builder-html.log
[  4%] Generating generated-sources/include/xpp/proto/composite.hpp
[  5%] Generating generated-sources/include/xpp/proto/randr.hpp
list: size, ['red', 'green', 'blue']
list: size, ['red', 'green', 'blue']
Scanning dependencies of target i3ipc++
[  6%] Building CXX object lib/i3ipcpp/CMakeFiles/i3ipc++.dir/src/ipc.cpp.o
[  7%] Generating generated-sources/include/xpp/proto/x.hpp
[  7%] Built target doc_man
Scanning dependencies of target polybar-msg
[  8%] Building CXX object bin/CMakeFiles/polybar-msg.dir/ipc.cpp.o
[  8%] Built target doc_html
[  9%] Building CXX object bin/CMakeFiles/polybar-msg.dir/utils/env.cpp.o
[ 10%] Building CXX object bin/CMakeFiles/polybar-msg.dir/utils/file.cpp.o
[ 11%] Building CXX object bin/CMakeFiles/polybar-msg.dir/utils/string.cpp.o
Scanning dependencies of target doc
[ 11%] Built target doc
[ 12%] Building CXX object lib/i3ipcpp/CMakeFiles/i3ipc++.dir/src/ipc-util.cpp.o
[ 13%] Linking CXX executable polybar-msg
[ 13%] Built target polybar-msg
[ 14%] Linking CXX static library libi3ipc++.a
[ 14%] Built target i3ipc++
Scanning dependencies of target xpp
[ 15%] Linking CXX static library libxpp.a
[ 15%] Built target xpp
Scanning dependencies of target poly
[ 17%] Building CXX object bin/CMakeFiles/poly.dir/adapters/alsa/control.cpp.o
[ 17%] Building CXX object bin/CMakeFiles/poly.dir/adapters/alsa/mixer.cpp.o
[ 18%] Building CXX object bin/CMakeFiles/poly.dir/adapters/net.cpp.o
[ 19%] Building CXX object bin/CMakeFiles/poly.dir/cairo/utils.cpp.o
[ 20%] Building CXX object bin/CMakeFiles/poly.dir/components/bar.cpp.o
[ 21%] Building CXX object bin/CMakeFiles/poly.dir/components/builder.cpp.o
[ 22%] Building CXX object bin/CMakeFiles/poly.dir/components/command_line.cpp.o
[ 23%] Building CXX object bin/CMakeFiles/poly.dir/adapters/net_nl.cpp.o
[ 25%] Building CXX object bin/CMakeFiles/poly.dir/components/config.cpp.o
[ 26%] Building CXX object bin/CMakeFiles/poly.dir/components/config_parser.cpp.o
[ 27%] Building CXX object bin/CMakeFiles/poly.dir/components/controller.cpp.o
[ 28%] Building CXX object bin/CMakeFiles/poly.dir/components/parser.cpp.o
[ 29%] Building CXX object bin/CMakeFiles/poly.dir/components/renderer.cpp.o
[ 30%] Building CXX object bin/CMakeFiles/poly.dir/components/screen.cpp.o
[ 31%] Building CXX object bin/CMakeFiles/poly.dir/components/taskqueue.cpp.o
[ 32%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/animation.cpp.o
[ 33%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/iconset.cpp.o
[ 34%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/label.cpp.o
[ 35%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/progressbar.cpp.o
[ 36%] Building CXX object bin/CMakeFiles/poly.dir/components/logger.cpp.o
[ 37%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/ramp.cpp.o
[ 38%] Building CXX object bin/CMakeFiles/poly.dir/events/signal_emitter.cpp.o
[ 39%] Building CXX object bin/CMakeFiles/poly.dir/events/signal_receiver.cpp.o
[ 40%] Building CXX object bin/CMakeFiles/poly.dir/modules/alsa.cpp.o
[ 41%] Building CXX object bin/CMakeFiles/poly.dir/modules/backlight.cpp.o
[ 42%] Building CXX object bin/CMakeFiles/poly.dir/modules/battery.cpp.o
[ 43%] Building CXX object bin/CMakeFiles/poly.dir/components/ipc.cpp.o
[ 44%] Building CXX object bin/CMakeFiles/poly.dir/modules/bspwm.cpp.o
[ 45%] Building CXX object bin/CMakeFiles/poly.dir/modules/counter.cpp.o
[ 46%] Building CXX object bin/CMakeFiles/poly.dir/modules/cpu.cpp.o
[ 47%] Building CXX object bin/CMakeFiles/poly.dir/modules/date.cpp.o
[ 48%] Building CXX object bin/CMakeFiles/poly.dir/modules/fs.cpp.o
[ 50%] Building CXX object bin/CMakeFiles/poly.dir/modules/i3.cpp.o
[ 51%] Building CXX object bin/CMakeFiles/poly.dir/modules/ipc.cpp.o
[ 52%] Building CXX object bin/CMakeFiles/poly.dir/modules/meta/base.cpp.o
[ 53%] Building CXX object bin/CMakeFiles/poly.dir/modules/network.cpp.o
[ 54%] Building CXX object bin/CMakeFiles/poly.dir/modules/script.cpp.o
[ 55%] Building CXX object bin/CMakeFiles/poly.dir/modules/systray.cpp.o
[ 56%] Building CXX object bin/CMakeFiles/poly.dir/modules/temperature.cpp.o
[ 57%] Building CXX object bin/CMakeFiles/poly.dir/modules/text.cpp.o
[ 58%] Building CXX object bin/CMakeFiles/poly.dir/modules/xbacklight.cpp.o
[ 59%] Building CXX object bin/CMakeFiles/poly.dir/modules/xkeyboard.cpp.o
[ 60%] Building CXX object bin/CMakeFiles/poly.dir/modules/xwindow.cpp.o
[ 61%] Building CXX object bin/CMakeFiles/poly.dir/modules/menu.cpp.o
[ 62%] Building CXX object bin/CMakeFiles/poly.dir/modules/memory.cpp.o
[ 63%] Building CXX object bin/CMakeFiles/poly.dir/modules/xworkspaces.cpp.o
[ 64%] Building CXX object bin/CMakeFiles/poly.dir/utils/actions.cpp.o
[ 65%] Building CXX object bin/CMakeFiles/poly.dir/utils/bspwm.cpp.o
[ 66%] Building CXX object bin/CMakeFiles/poly.dir/utils/color.cpp.o
[ 67%] Building CXX object bin/CMakeFiles/poly.dir/utils/command.cpp.o
[ 68%] Building CXX object bin/CMakeFiles/poly.dir/utils/concurrency.cpp.o
[ 69%] Building CXX object bin/CMakeFiles/poly.dir/utils/env.cpp.o
[ 70%] Building CXX object bin/CMakeFiles/poly.dir/utils/factory.cpp.o
[ 71%] Building CXX object bin/CMakeFiles/poly.dir/utils/i3.cpp.o
[ 72%] Building CXX object bin/CMakeFiles/poly.dir/utils/file.cpp.o
[ 73%] Building CXX object bin/CMakeFiles/poly.dir/utils/inotify.cpp.o
[ 75%] Building CXX object bin/CMakeFiles/poly.dir/utils/io.cpp.o
[ 76%] Building CXX object bin/CMakeFiles/poly.dir/utils/process.cpp.o
[ 77%] Building CXX object bin/CMakeFiles/poly.dir/utils/socket.cpp.o
[ 78%] Building CXX object bin/CMakeFiles/poly.dir/utils/string.cpp.o
[ 79%] Building CXX object bin/CMakeFiles/poly.dir/utils/throttle.cpp.o
[ 80%] Building CXX object bin/CMakeFiles/poly.dir/x11/atoms.cpp.o
[ 81%] Building CXX object bin/CMakeFiles/poly.dir/x11/background_manager.cpp.o
[ 82%] Building CXX object bin/CMakeFiles/poly.dir/x11/connection.cpp.o
[ 83%] Building CXX object bin/CMakeFiles/poly.dir/x11/extensions/composite.cpp.o
[ 84%] Building CXX object bin/CMakeFiles/poly.dir/x11/extensions/randr.cpp.o
[ 85%] Building CXX object bin/CMakeFiles/poly.dir/x11/extensions/xkb.cpp.o
[ 86%] Building CXX object bin/CMakeFiles/poly.dir/x11/icccm.cpp.o
[ 88%] Building CXX object bin/CMakeFiles/poly.dir/x11/ewmh.cpp.o
[ 88%] Building CXX object bin/CMakeFiles/poly.dir/x11/registry.cpp.o
[ 89%] Building CXX object bin/CMakeFiles/poly.dir/x11/tray_client.cpp.o
[ 90%] Building CXX object bin/CMakeFiles/poly.dir/x11/tray_manager.cpp.o
[ 91%] Building CXX object bin/CMakeFiles/poly.dir/x11/window.cpp.o
[ 92%] Building CXX object bin/CMakeFiles/poly.dir/x11/cursor.cpp.o
[ 93%] Building CXX object bin/CMakeFiles/poly.dir/x11/winspec.cpp.o
[ 94%] Building CXX object bin/CMakeFiles/poly.dir/x11/xresources.cpp.o
[ 95%] Building CXX object bin/CMakeFiles/poly.dir/x11/xembed.cpp.o
[ 96%] Building CXX object bin/CMakeFiles/poly.dir/__/generated-sources/settings.cpp.o
[ 97%] Linking CXX static library libpoly.a
[ 97%] Built target poly
Scanning dependencies of target polybar
[ 98%] Building CXX object bin/CMakeFiles/polybar.dir/main.cpp.o
[100%] Linking CXX executable polybar
[100%] Built target polybar
glibPreInstallPhase
installing
install flags: SHELL=/nix/store/a4yw1svqqk4d8lhwinn9xp847zz9gfma-bash-4.4-p23/bin/bash gsettingsschemadir=/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/gsettings-schemas/polybar-3.5.6/glib-2.0/schemas/ install
[  1%] sphinx-build html: see doc/builder-html.log
[  1%] Built target doc_html
[  2%] sphinx-build man: see doc/builder-man.log
[  2%] Built target doc_man
[  2%] Built target doc
[  7%] Built target xpp
[ 10%] Built target i3ipc++
[ 15%] Built target polybar-msg
[ 97%] Built target poly
[100%] Built target polybar
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/config
-- Up-to-date: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/objects.inv
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/searchindex.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/.buildinfo
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/custom.css
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/alabaster.css
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/underscore-1.12.0.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/minus.png
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/language_data.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/underscore.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/searchtools.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/plus.png
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/file.png
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/documentation_options.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/jquery.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/doctools.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/jquery-3.5.1.js
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/basic.css
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_static/pygments.css
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/search.html
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/genindex.html
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/user
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/user/actions.html
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/man
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/man/polybar.5.html
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/man/polybar.1.html
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/index.html
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/user
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/user/actions.rst.txt
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/man
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/man/polybar.5.rst.txt
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/man/polybar.1.rst.txt
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/index.rst.txt
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/dev
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/dev/release-workflow.rst.txt
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/_sources/dev/packaging.rst.txt
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/dev
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/dev/release-workflow.html
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/doc/polybar/dev/packaging.html
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/man/man1/polybar.1
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/man/man5/polybar.5
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/bash-completion/completions/polybar
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/zsh/site-functions/_polybar
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/zsh/site-functions/_polybar_msg
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/bin/polybar
-- Installing: /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/bin/polybar-msg
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6
shrinking /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/bin/.polybar-wrapped
shrinking /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/bin/polybar-msg
gzipping man pages under /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/share/man/
strip is /nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6/bin
patching script interpreter paths in /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6
checking for references to /build/ in /nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6...
/nix/store/9bi86rssxxzm9smd0w1fgxayp1rw3lwh-polybar-3.5.6
  ~/nixgits/nixpkgs/pkgs/applications/misc/polybar    master                                                     1m 52s 

`</pre>
