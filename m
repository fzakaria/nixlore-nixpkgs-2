From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: build failure since staging-next 2022-07-29
Date: Tue, 09 Aug 2022 16:45:27 +0000
Message-ID: <185808.c1209622643@nixpkgs.nixlore.dev>
In-Reply-To: <185808@nixpkgs.nixlore.dev>
References: <185808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185808#issuecomment-1209622643
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
< cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/share/locale -DCMAKE_INSTALL_LIB
EXECDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/share/doc/PrusaSlicer -DCMAKE
_INSTALL_INFODIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/incl
ude -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/bin
-DCMAKE_INSTALL_NAME_DIR=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/2vqbkw1s50pvk970k06wkzialgk7jp7v-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/s
tore/ydvvnn6mi99kyp9an1gnrcga1dr5v5x0-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/ydvvnn6mi99kyp9an1gnrcga1dr5v5x0-binutils-2.38/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jg81vm6ia0mpn09hrnd72ps56yl4c3vx-prusa-slicer-2.4.2 -DSLIC3R_FH
S=1 -DSLIC3R_GTK=3
---
> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/share/locale -DCMAKE_INSTALL_LIB
EXECDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/share/doc/PrusaSlicer -DCMAKE
_INSTALL_INFODIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/incl
ude -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/bin
-DCMAKE_INSTALL_NAME_DIR=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/s
tore/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/ranlib -DCMAKE_AR=/nix/store/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/494h5s7wknjcs4mzg8l68xx7di2dwcfy-prusa-slicer-2.4.2 -
DSLIC3R_FHS=1 -DSLIC3R_GTK=3
```
Previous working https://hydra.nixos.org/build/185878785
```
-DCMAKE_STRIP=/nix/store/2vqbkw1s50pvk970k06wkzialgk7jp7v-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/s
tore/ydvvnn6mi99kyp9an1gnrcga1dr5v5x0-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/ydvvnn6mi99kyp9an1gnrcga1dr5v5x0-binutils-2.38/bin/ar
```
Broken https://hydra.nixos.org/build/186156640
```
-DCMAKE_STRIP=/nix/store/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/s
tore/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/ranlib -DCMAKE_AR=/nix/store/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/ar
```
https://github.com/NixOS/nixpkgs/blob/bbd9e0bfd03cfedaa17f9360daa2f39e613b40b2/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L45-L47

i don't see other differences related to binutils, weird.
