From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tesseract4 fails to build on M1 Mac (macos 11.6)
Date: Sat, 06 Nov 2021 18:15:42 +0000
Message-ID: <143059.c962489947@nixpkgs.nixlore.dev>
In-Reply-To: <143059@nixpkgs.nixlore.dev>
References: <143059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143059#issuecomment-962489947
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A tesseract4
these 2 derivations will be built:
  /nix/store/hpqznlkf23hbn3y4cbjjynqf56jzirqq-tesseract-4.1.1.drv
  /nix/store/z71xz49sisnlf6lx3dfddl3gq3zlnvrk-tesseract-4.1.1.drv
building '/nix/store/hpqznlkf23hbn3y4cbjjynqf56jzirqq-tesseract-4.1.1.drv'...
unpacking sources
unpacking source archive /nix/store/7mf64czrkrvnf3zbyzsgk86p2ra8fvfm-source
source root is source
patching sources
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: configure.ac: creating directory config
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
libtoolize: copying file 'config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/l9xig9185fx6jx2dmy7wafp75qz0j8kd-autoconf-2.71/bin/autoconf --force
configure.ac:202: warning: AC_CHECK_HEADERS("tensorflow/core/framework/graph.pb.h"): you should use literals
./lib/autoconf/headers.m4:217: AC_CHECK_HEADERS is expanded from...
lib/m4sugar/m4sh.m4:699: AS_IF is expanded from...
configure.ac:202: the top level
configure.ac:398: warning: The macro `AC_HEADER_STDC' is obsolete.
configure.ac:398: You should run autoupdate.
./lib/autoconf/headers.m4:704: AC_HEADER_STDC is expanded from...
configure.ac:398: the top level
configure.ac:399: warning: The macro `AC_HEADER_TIME' is obsolete.
configure.ac:399: You should run autoupdate.
./lib/autoconf/headers.m4:743: AC_HEADER_TIME is expanded from...
configure.ac:399: the top level
autoreconf: running: /nix/store/l9xig9185fx6jx2dmy7wafp75qz0j8kd-autoconf-2.71/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:349: installing 'config/compile'
configure.ac:86: installing 'config/config.guess'
configure.ac:86: installing 'config/config.sub'
configure.ac:27: installing 'config/install-sh'
configure.ac:27: installing 'config/missing'
src/api/Makefile.am: installing 'config/depcomp'
parallel-tests: installing 'config/test-driver'
autoreconf: Leaving directory '.'
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
configuring
fixing libtool script ./config/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/07x89cnnwy8bfwyqvyxp9wyrnxn7vfi7-tesseract-4.1.1
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking for a BSD-compatible install... /nix/store/xj6rvikhcydyphsbsx3x4dxaa5n2ixac-coreutils-9.0/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/xj6rvikhcydyphsbsx3x4dxaa5n2ixac-coreutils-9.0/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking whether make supports nested variables... yes
checking dependency style of clang++... none
checking for a sed that does not truncate output... /nix/store/21bfd4yln3rri39ici9rsnpcj8hwcgbm-gnused-4.8/bin/sed
checking Major version... 4
checking Minor version... 1
checking Point version... 1
checking build system type... aarch64-apple-darwin21.1.0
checking host system type... aarch64-apple-darwin21.1.0
checking whether C++ compiler accepts -Werror=unused-command-line-argument... yes
checking whether C++ compiler accepts -mavx... no
checking whether C++ compiler accepts -mavx2... no
checking whether C++ compiler accepts -mfma... no
checking whether C++ compiler accepts -msse4.1... no
checking whether C++ compiler accepts -march=native... yes
checking --enable-graphics argument...
checking --enable-legacy argument...
checking for clang++ option to support OpenMP... unsupported
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/time.h... yes
checking for tiffio.h... yes
checking --enable-opencl argument...
checking for tensorflow/core/framework/graph.pb.h... no
checking for OpenCL framework
checking if -framework OpenCL works... no
checking --enable-visibility argument...
checking whether to use tessdata-prefix... yes
checking if compiling with clang... yes
checking whether to enable debugging...
checking whether byte ordering is bigendian... no
checking how to print strings... printf
checking for gcc... clang
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking for a sed that does not truncate output... (cached) /nix/store/21bfd4yln3rri39ici9rsnpcj8hwcgbm-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/xlhy6b2zi6fimqzm7ka94l793yclm5kz-gnugrep-3.7/bin/grep
checking for egrep... /nix/store/xlhy6b2zi6fimqzm7ka94l793yclm5kz-gnugrep-3.7/bin/grep -E
checking for fgrep... /nix/store/xlhy6b2zi6fimqzm7ka94l793yclm5kz-gnugrep-3.7/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 786432
checking how to convert aarch64-apple-darwin21.1.0 file names to aarch64-apple-darwin21.1.0 format... func_convert_file_noop
checking how to convert aarch64-apple-darwin21.1.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/xj6rvikhcydyphsbsx3x4dxaa5n2ixac-coreutils-9.0/bin/dd
checking how to truncate binary pipes... /nix/store/xj6rvikhcydyphsbsx3x4dxaa5n2ixac-coreutils-9.0/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin21.1.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... clang++ -E
checking for ld used by clang++... ld
checking if the linker (ld) is GNU ld... no
checking whether the clang++ linker (ld) supports shared libraries... yes
checking for clang++ option to produce PIC... -fno-common -DPIC
checking if clang++ PIC flag -fno-common -DPIC works... yes
checking if clang++ static flag -static works... no
checking if clang++ supports -c -o file.o... yes
checking if clang++ supports -c -o file.o... (cached) yes
checking whether the clang++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin21.1.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether C++ compiler accepts -std=c++11... yes
checking whether C++ compiler accepts -std=c++14... yes
checking whether C++ compiler accepts -std=c++17... yes
checking for library containing pthread_create... none required
checking for egrep... (cached) /nix/store/xlhy6b2zi6fimqzm7ka94l793yclm5kz-gnugrep-3.7/bin/grep -E
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for sys/ipc.h... yes
checking for sys/shm.h... yes
checking for limits.h... yes
checking for malloc.h... no
checking for _Bool... no
checking for stdbool.h that conforms to C99... yes
checking for asciidoc... false
checking for xsltproc... false
checking for wchar_t... yes
checking for long long int... yes
checking for off_t... yes
checking for mbstate_t... yes
checking pkg-config is at least version 0.9.0... yes
checking for libcurl... no
checking for lept >= 1.74... yes
checking for libarchive... no
checking for icu-uc >= 52.1... yes
checking for icu-i18n >= 52.1... yes
checking for pango >= 1.22.0... yes
checking for cairo... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating tesseract.pc
config.status: creating src/api/Makefile
config.status: creating src/api/tess_version.h
config.status: creating src/arch/Makefile
config.status: creating src/ccmain/Makefile
config.status: creating src/opencl/Makefile
config.status: creating src/ccstruct/Makefile
config.status: creating src/ccutil/Makefile
config.status: creating src/classify/Makefile
config.status: creating src/cutil/Makefile
config.status: creating src/dict/Makefile
config.status: creating src/lstm/Makefile
config.status: creating src/textord/Makefile
config.status: creating src/viewer/Makefile
config.status: creating src/wordrec/Makefile
config.status: creating tessdata/Makefile
config.status: creating tessdata/configs/Makefile
config.status: creating tessdata/tessconfigs/Makefile
config.status: creating unittest/Makefile
config.status: creating java/Makefile
config.status: creating java/com/Makefile
config.status: creating java/com/google/Makefile
config.status: creating java/com/google/scrollview/Makefile
config.status: creating java/com/google/scrollview/events/Makefile
config.status: creating java/com/google/scrollview/ui/Makefile
config.status: creating doc/Makefile
config.status: creating src/training/Makefile
config.status: creating config_auto.h
config.status: executing depfiles commands
config.status: executing libtool commands

Configuration is done.
You can now build and install tesseract by running:

$ make
$ sudo make install
$ sudo ldconfig

Documentation will not be built because asciidoc or xsltproc is missing.

Training tools can be built and installed with:

$ make training
$ sudo make training-install

building
build flags: -j8 -l8 SHELL=/nix/store/wbwcrf1g7ywmmw2lllc26r0zcdvassiq-bash-5.1-p8/bin/bash
make  all-recursive
make[1]: Entering directory '/private/tmp/nix-build-tesseract-4.1.1.drv-0/source'
Making all in src/arch
make[2]: Entering directory '/private/tmp/nix-build-tesseract-4.1.1.drv-0/source/src/arch'
/nix/store/wbwcrf1g7ywmmw2lllc26r0zcdvassiq-bash-5.1-p8/bin/bash ../../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I../..  -O2 -DNDEBUG -I../../src/ccstruct -I../../src/ccutil -I../../src/viewer  -I/nix/store/xa9k7z1k61gbic505p1sxmn2lwx510pn-leptonica-1.81.1/include/leptonica -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/qyhvimvqr3jxsl3fhrjiqlfq38zsjl9r-pango-1.48.10-dev/include/pango-1.0 -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include/glib-2.0 -I/nix/store/4spbly7vsc7d5xd03851c59833g7psv5-glib-2.70.0/lib/glib-2.0/include -I/nix/store/n86y0fppn30q11qwy80hfp67pr75vh5w-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/5z6wifcxsc3a1gkvwndcmxl1211zs06k-cairo-1.16.0-dev/include/cairo -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include/freetype2 -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include -O3 -ffast-math -march=native -mtune=native -g -O2 -std=c++17 -c -o libtesseract_native_la-dotproduct.lo `test -f 'dotproduct.cpp' || echo './'`dotproduct.cpp
/nix/store/wbwcrf1g7ywmmw2lllc26r0zcdvassiq-bash-5.1-p8/bin/bash ../../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I../..  -O2 -DNDEBUG -I../../src/ccstruct -I../../src/ccutil -I../../src/viewer      -I/nix/store/xa9k7z1k61gbic505p1sxmn2lwx510pn-leptonica-1.81.1/include/leptonica -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/qyhvimvqr3jxsl3fhrjiqlfq38zsjl9r-pango-1.48.10-dev/include/pango-1.0 -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include/glib-2.0 -I/nix/store/4spbly7vsc7d5xd03851c59833g7psv5-glib-2.70.0/lib/glib-2.0/include -I/nix/store/n86y0fppn30q11qwy80hfp67pr75vh5w-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/5z6wifcxsc3a1gkvwndcmxl1211zs06k-cairo-1.16.0-dev/include/cairo -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include/freetype2 -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include  -g -O2 -std=c++17 -c -o libtesseract_arch_la-intsimdmatrix.lo `test -f 'intsimdmatrix.cpp' || echo './'`intsimdmatrix.cpp
/nix/store/wbwcrf1g7ywmmw2lllc26r0zcdvassiq-bash-5.1-p8/bin/bash ../../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I../..  -O2 -DNDEBUG -I../../src/ccstruct -I../../src/ccutil -I../../src/viewer      -I/nix/store/xa9k7z1k61gbic505p1sxmn2lwx510pn-leptonica-1.81.1/include/leptonica -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/qyhvimvqr3jxsl3fhrjiqlfq38zsjl9r-pango-1.48.10-dev/include/pango-1.0 -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include/glib-2.0 -I/nix/store/4spbly7vsc7d5xd03851c59833g7psv5-glib-2.70.0/lib/glib-2.0/include -I/nix/store/n86y0fppn30q11qwy80hfp67pr75vh5w-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/5z6wifcxsc3a1gkvwndcmxl1211zs06k-cairo-1.16.0-dev/include/cairo -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include/freetype2 -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include  -g -O2 -std=c++17 -c -o libtesseract_arch_la-simddetect.lo `test -f 'simddetect.cpp' || echo './'`simddetect.cpp
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I../.. -O2 -DNDEBUG -I../../src/ccstruct -I../../src/ccutil -I../../src/viewer -I/nix/store/xa9k7z1k61gbic505p1sxmn2lwx510pn-leptonica-1.81.1/include/leptonica -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/qyhvimvqr3jxsl3fhrjiqlfq38zsjl9r-pango-1.48.10-dev/include/pango-1.0 -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include/glib-2.0 -I/nix/store/4spbly7vsc7d5xd03851c59833g7psv5-glib-2.70.0/lib/glib-2.0/include -I/nix/store/n86y0fppn30q11qwy80hfp67pr75vh5w-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/5z6wifcxsc3a1gkvwndcmxl1211zs06k-cairo-1.16.0-dev/include/cairo -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include/freetype2 -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include -g -O2 -std=c++17 -c simddetect.cpp  -fno-common -DPIC -o .libs/libtesseract_arch_la-simddetect.o
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I../.. -O2 -DNDEBUG -I../../src/ccstruct -I../../src/ccutil -I../../src/viewer -I/nix/store/xa9k7z1k61gbic505p1sxmn2lwx510pn-leptonica-1.81.1/include/leptonica -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/qyhvimvqr3jxsl3fhrjiqlfq38zsjl9r-pango-1.48.10-dev/include/pango-1.0 -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include/glib-2.0 -I/nix/store/4spbly7vsc7d5xd03851c59833g7psv5-glib-2.70.0/lib/glib-2.0/include -I/nix/store/n86y0fppn30q11qwy80hfp67pr75vh5w-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/5z6wifcxsc3a1gkvwndcmxl1211zs06k-cairo-1.16.0-dev/include/cairo -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include/freetype2 -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include -g -O2 -std=c++17 -c intsimdmatrix.cpp  -fno-common -DPIC -o .libs/libtesseract_arch_la-intsimdmatrix.o
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I../.. -O2 -DNDEBUG -I../../src/ccstruct -I../../src/ccutil -I../../src/viewer -I/nix/store/xa9k7z1k61gbic505p1sxmn2lwx510pn-leptonica-1.81.1/include/leptonica -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/dbn7yxiryp8rf2hh5gacvjijp5qmg24w-icu4c-69.1-dev/include -I/nix/store/qyhvimvqr3jxsl3fhrjiqlfq38zsjl9r-pango-1.48.10-dev/include/pango-1.0 -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include -I/nix/store/ly2x33rz1png0kgsg3my3if9wz9jql8k-glib-2.70.0-dev/include/glib-2.0 -I/nix/store/4spbly7vsc7d5xd03851c59833g7psv5-glib-2.70.0/lib/glib-2.0/include -I/nix/store/n86y0fppn30q11qwy80hfp67pr75vh5w-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/5z6wifcxsc3a1gkvwndcmxl1211zs06k-cairo-1.16.0-dev/include/cairo -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include/freetype2 -I/nix/store/fy8803ki53cnnc12230a6f5v3b30l4k1-freetype-2.11.0-dev/include -O3 -ffast-math -march=native -mtune=native -g -O2 -std=c++17 -c dotproduct.cpp  -fno-common -DPIC -o .libs/libtesseract_native_la-dotproduct.o
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:145:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/iterator:419:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__functional_base:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/type_traits:417:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/cstddef:37:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/bit:58:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/limits:105:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/type_traits:417:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/cstddef:37:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:145:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/iterator:419:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__functional_base:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/type_traits:418:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/bit:58:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/limits:105:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/type_traits:418:
../../version:1:1: error: expected unqualified-id
4.1.1
^
/nix/store/wbwcrf1g7ywmmw2lllc26r0zcdvassiq-bash-5.1-p8/bin/bash ../../libtool  --tag=CXX   --mode=link clang++ -O3 -ffast-math -march=native -mtune=native -g -O2 -std=c++17   -o libtesseract_native.la  libtesseract_native_la-dotproduct.lo
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/bit:58:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/limits:121:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/bit:60:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:145:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/iterator:419:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__functional_base:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/typeinfo:60:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/exception:83:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:145:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/iterator:419:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__functional_base:17:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/new:93:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:642:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/utility:205:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:145:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/iterator:419:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__functional_base:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/utility:205:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:145:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/iterator:423:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:643:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:668:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/typeinfo:60:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/exception:83:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:146:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/limits:121:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:643:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:671:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/new:93:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:643:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:674:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/iterator:423:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:147:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/functional:504:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:677:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/tuple:154:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:643:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:677:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/tuple:154:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:147:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/functional:504:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:681:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/atomic:571:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__threading_support:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/chrono:831:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:643:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:681:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/atomic:571:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__threading_support:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/chrono:831:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:643:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:681:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/atomic:576:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:147:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/functional:504:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:681:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/atomic:576:
../../version:1:1: error: expected unqualified-id
4.1.1
^
libtool: link: ar cru .libs/libtesseract_native.a .libs/libtesseract_native_la-dotproduct.o
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:643:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:683:
../../version:1:1: error: expected unqualified-id
In file included from simddetect.cpp:18:
4.1.1In file included from
/nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:^147
:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/functional:504:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/memory:683:
../../version:1:1: error: expected unqualified-id
4.1.1
^
libtool: link: ranlib .libs/libtesseract_native.a
libtool: link: ( cd ".libs" && rm -f "libtesseract_native.la" && ln -s "../libtesseract_native.la" "libtesseract_native.la" )
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:147:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/functional:507:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:644:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/functional:507:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:648:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:148:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/cmath:309:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:18:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/numeric:149:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:21:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:14:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/bit:60:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:21:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:276:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/__bit_reference:15:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/algorithm:648:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:19:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:285:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:21:
In file included from ./intsimdmatrix.h:23:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/vector:285:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:20:
In file included from ../../src/ccutil/genericvector.h:29:
In file included from ../../src/ccutil/helpers.h:28:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/string:506:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/string_view:181:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:20:
In file included from ../../src/ccutil/genericvector.h:29:
In file included from ../../src/ccutil/helpers.h:28:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/string:519:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:22:
In file included from ../../src/ccutil/params.h:24:
In file included from ../../src/ccutil/genericvector.h:29:
In file included from ../../src/ccutil/helpers.h:28:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/string:506:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/string_view:181:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from simddetect.cpp:22:
In file included from ../../src/ccutil/params.h:24:
In file included from ../../src/ccutil/genericvector.h:29:
In file included from ../../src/ccutil/helpers.h:28:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/string:519:
../../version:1:1: error: expected unqualified-id
4.1.1
^
In file included from intsimdmatrix.cpp:21:
In file included from ../../src/ccstruct/matrix.h:31:
In file included from /nix/store/n0y881q3x2sjpaadiv274di4432wrv0q-libcxx-11.1.0-dev/include/c++/v1/cmath:309:
../../version:1:1: error: expected unqualified-id
4.1.1
^
19 errors generated.
make[2]: *** [Makefile:585: libtesseract_arch_la-simddetect.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
18 errors generated.
make[2]: *** [Makefile:578: libtesseract_arch_la-intsimdmatrix.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-tesseract-4.1.1.drv-0/source/src/arch'
make[1]: *** [Makefile:505: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-tesseract-4.1.1.drv-0/source'
make: *** [Makefile:414: all] Error 2
error: builder for '/nix/store/hpqznlkf23hbn3y4cbjjynqf56jzirqq-tesseract-4.1.1.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/z71xz49sisnlf6lx3dfddl3gq3zlnvrk-tesseract-4.1.1.drv' failed to build
```
