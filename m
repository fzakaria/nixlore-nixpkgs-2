From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Sat, 02 Jan 2021 04:03:35 +0000
Message-ID: <108164.c753427898@nixpkgs.nixlore.dev>
In-Reply-To: <108164@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#issuecomment-753427898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108164` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- solanum
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/44zq60jkgw890hlh3diw3fqk8da6jfd7-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/j4rd55g4135qi3w15gxk3ji11fjhnxcc-dont-create-logdir.patch
patching file Makefile.am
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: configure.ac: adding subdirectory librb to autoreconf
autoreconf: Entering directory `librb'
autoreconf: running: aclocal --force 
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: Consider adding 'AC_CONFIG_MACRO_DIRS([m4])' to configure.ac,
libtoolize: and rerunning libtoolize and aclocal.
libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
autoreconf: running: /nix/store/jx1544lsfclw16kgn3fb0miqzvgynb4z-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/jx1544lsfclw16kgn3fb0miqzvgynb4z-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:17: installing './compile'
configure.ac:56: installing './config.guess'
configure.ac:56: installing './config.sub'
configure.ac:11: installing './missing'
src/Makefile.am: installing './depcomp'
autoreconf: Leaving directory `librb'
autoreconf: configure.ac: subdirectory libltdl not present
autoreconf: configure.ac: creating directory libltdl/config
autoreconf: cannot create libltdl/config: No such file or directory
autoreconf: running: libtoolize --copy --force --ltdl
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'libltdl/config'.
libtoolize: copying file 'libltdl/config/compile'
libtoolize: copying file 'libltdl/config/config.guess'
libtoolize: copying file 'libltdl/config/config.sub'
libtoolize: copying file 'libltdl/config/depcomp'
libtoolize: copying file 'libltdl/config/install-sh'
libtoolize: copying file 'libltdl/config/missing'
libtoolize: copying file 'libltdl/config/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltargz.m4'
libtoolize: copying file 'm4/ltdl.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
libtoolize: putting libltdl files in LT_CONFIG_LTDL_DIR, 'libltdl'.
libtoolize: copying file 'libltdl/COPYING.LIB'
libtoolize: creating file 'libltdl/Makefile.am'
libtoolize: copying file 'libltdl/README'
libtoolize: creating file 'libltdl/configure.ac'
libtoolize: copying file 'libltdl/aclocal.m4'
libtoolize: creating file 'libltdl/Makefile.in'
libtoolize: copying file 'libltdl/config-h.in'
libtoolize: creating file 'libltdl/configure'
libtoolize: copying file 'libltdl/libltdl/lt__alloc.h'
libtoolize: copying file 'libltdl/libltdl/lt__argz_.h'
libtoolize: copying file 'libltdl/libltdl/lt__dirent.h'
libtoolize: copying file 'libltdl/libltdl/lt__glibc.h'
libtoolize: copying file 'libltdl/libltdl/lt__private.h'
libtoolize: copying file 'libltdl/libltdl/lt__strl.h'
libtoolize: copying file 'libltdl/libltdl/lt_dlloader.h'
libtoolize: copying file 'libltdl/libltdl/lt_error.h'
libtoolize: copying file 'libltdl/libltdl/lt_system.h'
libtoolize: copying file 'libltdl/libltdl/slist.h'
libtoolize: copying file 'libltdl/loaders/dld_link.c'
libtoolize: copying file 'libltdl/loaders/dlopen.c'
libtoolize: copying file 'libltdl/loaders/dyld.c'
libtoolize: copying file 'libltdl/loaders/load_add_on.c'
libtoolize: copying file 'libltdl/loaders/loadlibrary.c'
libtoolize: copying file 'libltdl/loaders/preopen.c'
libtoolize: copying file 'libltdl/loaders/shl_load.c'
libtoolize: copying file 'libltdl/lt__alloc.c'
libtoolize: copying file 'libltdl/lt__argz.c'
libtoolize: copying file 'libltdl/lt__dirent.c'
libtoolize: copying file 'libltdl/lt__strl.c'
libtoolize: copying file 'libltdl/lt_dlloader.c'
libtoolize: copying file 'libltdl/lt_error.c'
libtoolize: copying file 'libltdl/ltdl.c'
libtoolize: copying file 'libltdl/ltdl.h'
libtoolize: copying file 'libltdl/slist.c'
configure.ac:28: installing 'libltdl/config/ar-lib'
configure.ac: installing 'libltdl/config/ylwrap'
autoreconf: Leaving directory `.'
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing libtool script ./librb/ltmain.sh
fixing libtool script ./libltdl/config/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/rc9y0qaih79k3l3df2j7cvyrfyn4r9i8-solanum-unstable-2020-12-14 --enable-epoll --enable-ipv6 --enable-openssl=/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev --with-program-prefix=solanum- --localstatedir=/var/lib/solanum --with-rundir=/run/solanum --with-logdir=/var/log/solanum
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep
checking for egrep... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for clang option to accept ISO C99... none needed
checking for a BSD-compatible install... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/install -c
checking whether build environment is sane... yes
/nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash: /private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/missing: No such file or directory
configure: WARNING: 'missing' script is too old or missing
checking for a thread-safe mkdir -p... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking whether make supports nested variables... yes
checking dependency style of clang... none
checking whether make supports nested variables... (cached) yes
checking the archiver (ar) interface... ar
checking build system type... x86_64-apple-darwin19.6.0
checking host system type... x86_64-apple-darwin19.6.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/ny04sffdhiin03z4s6fd73mqnz1cfgvf-gnused-4.8/bin/sed
checking for fgrep... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 49152
checking how to convert x86_64-apple-darwin19.6.0 file names to x86_64-apple-darwin19.6.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin19.6.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/dd
checking how to truncate binary pipes... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/dd bs=4096 count=1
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
checking dynamic linker characteristics... darwin19.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking for dlopen in -ldl... yes
checking whether a program can dlopen itself... yes
checking whether a statically linked program can dlopen itself... yes
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking what extension is used for runtime loadable modules... .so
checking what variable specifies run-time module search path... DYLD_LIBRARY_PATH
checking for the default library search path... /usr/local/lib /lib /usr/lib
checking for library containing dlopen... none required
checking for dlerror... yes
checking for shl_load... no
checking for shl_load in -ldld... no
checking for dld_link in -ldld... no
checking for _ prefix in compiled symbols... yes
checking whether we have to add an underscore for dlsym... no
checking whether deplibs are loaded by dlopen... yes
checking for argz.h... no
checking for error_t... no
checking for argz_add... no
checking for argz_append... no
checking for argz_count... no
checking for argz_create_sep... no
checking for argz_insert... no
checking for argz_next... no
checking for argz_stringify... no
checking whether libtool supports -dlopen/-dlpreopen... yes
checking for ltdl.h... yes
checking whether lt_dlinterface_register is declared... yes
checking for lt_dladvise_preload in -lltdl... yes
checking where to find libltdl headers... 
checking where to find libltdl library... -lltdl
checking for unistd.h... (cached) yes
checking for dl.h... no
checking for sys/dl.h... no
checking for dld.h... no
checking for mach-o/dyld.h... yes
checking for dirent.h... yes
checking for closedir... yes
checking for opendir... yes
checking for readdir... yes
checking for strlcat... yes
checking for strlcpy... yes
checking for /dev/null... yes
checking for library containing strerror... none required
checking for inline... inline
checking whether make sets $(MAKE)... (cached) yes
checking for rm... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/rm
checking for cp... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/cp
checking for mv... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/mv
checking for ln... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/ln
checking for sed... (cached) /nix/store/ny04sffdhiin03z4s6fd73mqnz1cfgvf-gnused-4.8/bin/sed
checking for ar... /nix/store/jp0bhf9dxx9n324hm24rr3nhcggib1f2-cctools-binutils-darwin-949.0.1/bin/ar
checking for ld... /nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld
checking for ranlib... /nix/store/jp0bhf9dxx9n324hm24rr3nhcggib1f2-cctools-binutils-darwin-949.0.1/bin/ranlib
checking for touch... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/touch
checking for bison... bison -y
checking for flex... flex
checking lex output file root... lex.yy
checking lex library... -lfl
checking whether yytext is a pointer... yes
checking for ANSI C header files... (cached) yes
checking for stdbool.h that conforms to C99... yes
checking for _Bool... yes
checking crypt.h usability... no
checking crypt.h presence... no
checking for crypt.h... no
checking sys/resource.h usability... yes
checking sys/resource.h presence... yes
checking for sys/resource.h... yes
checking sys/param.h usability... yes
checking sys/param.h presence... yes
checking for sys/param.h... yes
checking errno.h usability... yes
checking errno.h presence... yes
checking for errno.h... yes
checking sys/syslog.h usability... yes
checking sys/syslog.h presence... yes
checking for sys/syslog.h... yes
checking stddef.h usability... yes
checking stddef.h presence... yes
checking for stddef.h... yes
checking sys/wait.h usability... yes
checking sys/wait.h presence... yes
checking for sys/wait.h... yes
checking wait.h usability... no
checking wait.h presence... no
checking for wait.h... no
checking sys/epoll.h usability... no
checking sys/epoll.h presence... no
checking for sys/epoll.h... no
checking sys/uio.h usability... yes
checking sys/uio.h presence... yes
checking for sys/uio.h... yes
checking machine/endian.h usability... yes
checking machine/endian.h presence... yes
checking for machine/endian.h... yes
checking for an ANSI C-conforming const... yes
checking for pid_t... yes
checking for size_t... yes
checking size of short... 2
checking size of int... 4
checking size of long... 8
checking size of long long... 8
checking for library containing socket... none required
checking for library containing crypt... none required
checking whether byte ordering is bigendian... no
checking stdarg.h usability... yes
checking stdarg.h presence... yes
checking for stdarg.h... yes
checking for strlcat... (cached) yes
checking for strlcpy... (cached) yes
checking for int16_t... yes
checking for int32_t... yes
checking for sa_family_t... yes
checking for uintptr_t... yes
checking for snprintf... yes
checking for vsnprintf... yes
checking for socketpair... yes
checking for mmap... yes
checking for gettimeofday... yes
checking for strdup... yes
checking for strndup... yes
checking for working alloca.h... yes
checking for alloca... yes
checking for nanosleep... yes
checking for OpenSSL... /nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev
checking for OpenSSL 0.9.6 or above... found
checking for RSA_free in -lcrypto... yes
checking pkg-config is at least version 0.9.0... yes
checking for HS... no
checking hs_common.h usability... no
checking hs_common.h presence... no
checking for hs_common.h... no
checking for hs_scan... no
checking zlib.h usability... no
checking zlib.h presence... no
checking for zlib.h... no
checking netinet/sctp.h usability... no
checking netinet/sctp.h presence... no
checking for netinet/sctp.h... no
checking for SQLITE... yes
checking whether to modify logdir... yes
checking whether to modify helpdir... no
checking whether to modify moduledir... no
checking whether or modify rundir... yes
checking for program prefix... "solanum-"
checking whether custom branding is requested... no
checking whether a custom version is requested... no
checking if you want to do a profile build... no
checking for the ld -rpath flag... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating authd/Makefile
config.status: creating bandb/Makefile
config.status: creating ssld/Makefile
config.status: creating wsockd/Makefile
config.status: creating extensions/Makefile
config.status: creating ircd/Makefile
config.status: creating modules/Makefile
config.status: creating tests/Makefile
config.status: creating tools/Makefile
config.status: creating tools/genssl
config.status: creating doc/Makefile
config.status: creating help/Makefile
config.status: creating include/setup.h
config.status: executing depfiles commands
config.status: executing libtool commands
rm: cannot remove 'libtoolT': No such file or directory
config.status: executing tools/genssl_chmod commands
=== configuring in librb (/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb)
configure: running /nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash ./configure --disable-option-checking '--prefix=/nix/store/rc9y0qaih79k3l3df2j7cvyrfyn4r9i8-solanum-unstable-2020-12-14'  '--disable-static' '--disable-dependency-tracking' '--enable-epoll' '--enable-ipv6' '--enable-openssl=/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev' '--with-program-prefix=solanum-' '--localstatedir=/var/lib/solanum' '--with-rundir=/run/solanum' '--with-logdir=/var/log/solanum' 'CC=clang' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib/pkgconfig:/nix/store/kn5j359rxi8bk4d0zvw3i29b2x5z4ggj-sqlite-3.34.0-dev/lib/pkgconfig:/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib/pkgconfig:/nix/store/kn5j359rxi8bk4d0zvw3i29b2x5z4ggj-sqlite-3.34.0-dev/lib/pkgconfig' --cache-file=/dev/null --srcdir=.
checking for a BSD-compatible install... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking whether make supports the include directive... yes (GNU style)
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep
checking for egrep... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for clang option to accept ISO C99... none needed
checking for egrep... (cached) /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep -E
checking for a sed that does not truncate output... /nix/store/ny04sffdhiin03z4s6fd73mqnz1cfgvf-gnused-4.8/bin/sed
checking whether to enable maintainer-specific portions of Makefiles... no
checking for library containing strerror... none required
checking for inline... inline
checking for an ANSI C-conforming const... yes
checking whether byte ordering is bigendian... no
checking whether make sets $(MAKE)... (cached) yes
checking for automake... /nix/store/7pxpyik8xjydp027gzjns466paylg1ss-automake-1.16.3/bin/automake
checking for aclocal... /nix/store/7pxpyik8xjydp027gzjns466paylg1ss-automake-1.16.3/bin/aclocal
checking for autoheader... /nix/store/jx1544lsfclw16kgn3fb0miqzvgynb4z-autoconf-2.69/bin/autoheader
checking for as... /nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/as
checking for rm... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/rm
checking for cp... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/cp
checking for mv... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/mv
checking for ln... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/ln
checking for touch... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/touch
checking build system type... x86_64-apple-darwin19.6.0
checking host system type... x86_64-apple-darwin19.6.0
checking how to print strings... printf
checking for a sed that does not truncate output... (cached) /nix/store/ny04sffdhiin03z4s6fd73mqnz1cfgvf-gnused-4.8/bin/sed
checking for fgrep... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep -F
checking for ld used by clang... /nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld
checking if the linker (/nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 49152
checking how to convert x86_64-apple-darwin19.6.0 file names to x86_64-apple-darwin19.6.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin19.6.0 file names to toolchain format... func_convert_file_noop
checking for /nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... /nix/store/jp0bhf9dxx9n324hm24rr3nhcggib1f2-cctools-binutils-darwin-949.0.1/bin/ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/dd
checking how to truncate binary pipes... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/dd bs=4096 count=1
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
checking if clang supports -c -o file.o... rm: cannot remove 'conftest*': No such file or directory
yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (/nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin19.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for pid_t... yes
checking for size_t... yes
checking for ssize_t... yes
checking for uid_t in sys/types.h... yes
checking for ANSI C header files... (cached) yes
checking crypt.h usability... no
checking crypt.h presence... no
checking for crypt.h... no
checking for unistd.h... (cached) yes
checking sys/socket.h usability... yes
checking sys/socket.h presence... yes
checking for sys/socket.h... yes
checking for sys/stat.h... (cached) yes
checking sys/time.h usability... yes
checking sys/time.h presence... yes
checking for sys/time.h... yes
checking time.h usability... yes
checking time.h presence... yes
checking for time.h... yes
checking netinet/in.h usability... yes
checking netinet/in.h presence... yes
checking for netinet/in.h... yes
checking netinet/tcp.h usability... yes
checking netinet/tcp.h presence... yes
checking for netinet/tcp.h... yes
checking netinet/sctp.h usability... no
checking netinet/sctp.h presence... no
checking for netinet/sctp.h... no
checking arpa/inet.h usability... yes
checking arpa/inet.h presence... yes
checking for arpa/inet.h... yes
checking errno.h usability... yes
checking errno.h presence... yes
checking for errno.h... yes
checking sys/uio.h usability... yes
checking sys/uio.h presence... yes
checking for sys/uio.h... yes
checking spawn.h usability... yes
checking spawn.h presence... yes
checking for spawn.h... yes
checking sys/poll.h usability... yes
checking sys/poll.h presence... yes
checking for sys/poll.h... yes
checking sys/epoll.h usability... no
checking sys/epoll.h presence... no
checking for sys/epoll.h... no
checking sys/select.h usability... yes
checking sys/select.h presence... yes
checking for sys/select.h... yes
checking sys/devpoll.h usability... no
checking sys/devpoll.h presence... no
checking for sys/devpoll.h... no
checking sys/event.h usability... yes
checking sys/event.h presence... yes
checking for sys/event.h... yes
checking port.h usability... no
checking port.h presence... no
checking for port.h... no
checking signal.h usability... yes
checking signal.h presence... yes
checking for signal.h... yes
checking sys/signalfd.h usability... no
checking sys/signalfd.h presence... no
checking for sys/signalfd.h... no
checking sys/timerfd.h usability... no
checking sys/timerfd.h presence... no
checking for sys/timerfd.h... no
checking whether time.h and sys/time.h may both be included... yes
checking for library containing socket... none required
checking for struct sockaddr.sa_len... yes
checking for socklen_t... yes
checking for struct sockaddr_storage... yes
checking stdarg.h usability... yes
checking stdarg.h presence... yes
checking for stdarg.h... yes
checking for sa_family_t... yes
checking for snprintf... yes
checking for vsnprintf... yes
checking for socketpair... yes
checking for gettimeofday... yes
checking for writev... yes
checking for sendmsg... yes
checking for gmtime_r... yes
checking for strtok_r... yes
checking for usleep... yes
checking for posix_spawn... yes
checking for getexecname... no
checking for strlcpy... yes
checking for strlcat... yes
checking for strnlen... yes
checking for strcasestr... yes
checking for strcasecmp... yes
checking for strncasecmp... yes
checking for fstat... yes
checking for signalfd... no
checking for select... yes
checking for poll... yes
checking for kevent... yes
checking for port_create... no
checking for epoll_ctl... no
checking for arc4random... yes
checking for getrusage... yes
checking for timerfd_create... no
checking for library containing dlinfo... no
checking for library containing nanosleep... none required
checking for library containing timer_create... no
checking for a working timer_create(CLOCK_REALTIME)... no
checking for a working timerfd_create(CLOCK_REALTIME)... no
checking for working alloca.h... yes
checking for alloca... yes
checking vfork.h usability... no
checking vfork.h presence... no
checking for vfork.h... no
checking for fork... yes
checking for vfork... yes
checking for working fork... yes
checking for working vfork... (cached) yes
checking for stdlib.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/param.h... yes
checking for getpagesize... yes
checking for working mmap... yes
checking for /dev/poll... no
checking for OpenSSL... /nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev
checking for OpenSSL 0.9.7 or above... found
checking for RAND_status in -lcrypto... yes
checking for SSL_read in -lssl... yes
checking for mbedtls_ssl_init in -lmbedtls... no
checking for GnuTLS... checking pkg-config is at least version 0.9.0... yes
checking for gnutls... no
checking for netinet/sctp.h... (cached) no
checking if you want to do a profile build... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating src/Makefile
config.status: creating Makefile
config.status: creating librb.pc
config.status: creating include/librb_config.h
config.status: executing depfiles commands
config.status: executing libtool commands
rm: cannot remove 'libtoolT': No such file or directory
config.status: executing include/librb-config.h commands

Compiling librb devel

Installing into: /nix/store/rc9y0qaih79k3l3df2j7cvyrfyn4r9i8-solanum-unstable-2020-12-14
Assert debugging ............... no
SSL Type........................ openssl
SCTP............................ no

=== configuring in libltdl (/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/libltdl)
configure: running /nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash ./configure --disable-option-checking '--prefix=/nix/store/rc9y0qaih79k3l3df2j7cvyrfyn4r9i8-solanum-unstable-2020-12-14'  '--disable-static' '--disable-dependency-tracking' '--enable-epoll' '--enable-ipv6' '--enable-openssl=/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev' '--with-program-prefix=solanum-' '--localstatedir=/var/lib/solanum' '--with-rundir=/run/solanum' '--with-logdir=/var/log/solanum' 'CC=clang' 'PKG_CONFIG=pkg-config' 'PKG_CONFIG_PATH=/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib/pkgconfig:/nix/store/kn5j359rxi8bk4d0zvw3i29b2x5z4ggj-sqlite-3.34.0-dev/lib/pkgconfig:/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib/pkgconfig:/nix/store/kn5j359rxi8bk4d0zvw3i29b2x5z4ggj-sqlite-3.34.0-dev/lib/pkgconfig' --cache-file=/dev/null --srcdir=.
checking for a BSD-compatible install... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking build system type... x86_64-apple-darwin19.6.0
checking host system type... x86_64-apple-darwin19.6.0
checking how to print strings... printf
checking for style of include used by make... GNU
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking for a sed that does not truncate output... /nix/store/ny04sffdhiin03z4s6fd73mqnz1cfgvf-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep
checking for egrep... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep -E
checking for fgrep... /nix/store/6bwpdgnv13h9agfx7zzsnzdh8gigw2vv-gnugrep-3.6/bin/grep -F
checking for ld used by clang... /nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld
checking if the linker (/nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 49152
checking how to convert x86_64-apple-darwin19.6.0 file names to x86_64-apple-darwin19.6.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin19.6.0 file names to toolchain format... func_convert_file_noop
checking for /nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... /nix/store/jp0bhf9dxx9n324hm24rr3nhcggib1f2-cctools-binutils-darwin-949.0.1/bin/ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/dd
checking how to truncate binary pipes... /nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/dd bs=4096 count=1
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
checking how to run the C preprocessor... clang -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (/nix/store/0nlwbj5qbdf7r58x2iqz0a17az2j5fdn-clang-wrapper-7.1.0/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin19.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking for dlopen in -ldl... yes
checking whether a program can dlopen itself... yes
checking whether a statically linked program can dlopen itself... yes
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking what extension is used for runtime loadable modules... .so
checking what variable specifies run-time module search path... DYLD_LIBRARY_PATH
checking for the default library search path... /usr/local/lib /lib /usr/lib
checking for library containing dlopen... none required
checking for dlerror... yes
checking for shl_load... no
checking for shl_load in -ldld... no
checking for dld_link in -ldld... no
checking for _ prefix in compiled symbols... yes
checking whether we have to add an underscore for dlsym... no
checking whether deplibs are loaded by dlopen... yes
checking for argz.h... no
checking for error_t... no
checking for argz_add... no
checking for argz_append... no
checking for argz_count... no
checking for argz_create_sep... no
checking for argz_insert... no
checking for argz_next... no
checking for argz_stringify... no
checking whether libtool supports -dlopen/-dlpreopen... yes
checking for unistd.h... (cached) yes
checking for dl.h... no
checking for sys/dl.h... no
checking for dld.h... no
checking for mach-o/dyld.h... yes
checking for dirent.h... yes
checking for closedir... yes
checking for opendir... yes
checking for readdir... yes
checking for strlcat... yes
checking for strlcpy... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands

Configuration of solanum-1.0-dev:
	Install directory  : /nix/store/rc9y0qaih79k3l3df2j7cvyrfyn4r9i8-solanum-unstable-2020-12-14

	Ziplinks           : no
	OpenSSL            : yes
	SCTP               : no

	Nickname length    : 31
	Topic length       : 390

Use (g)make to compile solanum, then (g)make install to install it.

@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash
make  all-recursive
make[1]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source'
Making all in librb
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
make  all-recursive
make[3]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
Making all in src
make[4]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb/src'
/nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash ./version.c.SH
Extracting librb/src/version.c...
/nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/cp version.c version.c.last
make  all-am
make[5]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb/src'
  CC       unix.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       win32.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       crypt.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       balloc.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       commio.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       mbedtls.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       openssl.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       gnutls.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       nossl.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       event.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       rb_lib.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       rb_memory.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       linebuf.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       tools.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       helper.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       devpoll.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       epoll.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       poll.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       ports.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       sigio.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       select.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       kqueue.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       rawbuf.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       patricia.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       dictionary.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       radixtree.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
  CC       arc4random.lo
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
clang-7: [0;1;35mwarning: [0margument unused during compilation: '-L/nix/store/r7glhc06wpn3bvsyd7aaw0b1nlf5im7n-openssl-1.1.1i-dev/lib' [-Wunused-command-line-argument][0m
/nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash ../libtool --silent --mode=compile clang -g -O2 -Wall  -c version.c -o version.lo
  CCLD     librb.la
make[5]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb/src'
make[4]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb/src'
make[4]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
make[4]: Nothing to be done for 'all-am'.
make[4]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
make[3]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
Making all in ircd
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ircd'
  YACC     ircd_parser.c
updating ircd_parser.h
/nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash version.c.SH
Extracting solanum/src/version.c...
/nix/store/rv9ff7sr4r30rin89ki1v5vqr0dndwad-coreutils-8.32/bin/cp version.c version.c.last
touch version.c.SH
make  all-am
make[3]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ircd'
  CC       main.o
  CC       authproc.lo
  CC       bandbi.lo
  CC       cache.lo
  CC       capability.lo
  CC       channel.lo
  CC       chmode.lo
  CC       class.lo
  CC       client.lo
  CC       dns.lo
  CC       extban.lo
  CC       getopt.lo
  CC       hash.lo
  CC       hook.lo
  CC       hostmask.lo
  CC       ircd.lo
  CC       ircd_parser.lo
  LEX      ircd_lexer.c
  CC       ircd_lexer.lo
  CC       ircd_signal.lo
  CC       listener.lo
  CC       logger.lo
  CC       match.lo
  CC       modules.lo
  CC       monitor.lo
  CC       msgbuf.lo
  CC       newconf.lo
  CC       operhash.lo
  CC       packet.lo
  CC       parse.lo
  CC       privilege.lo
  CC       ratelimit.lo
  CC       reject.lo
  CC       restart.lo
  CC       s_conf.lo
  CC       s_newconf.lo
  CC       s_serv.lo
  CC       s_user.lo
  CC       scache.lo
  CC       send.lo
  CC       snomask.lo
  CC       sslproc.lo
  CC       substitution.lo
  CC       supported.lo
  CC       tgchange.lo
  CC       version.lo
  CC       whowas.lo
  CC       wsproc.lo
  CCLD     libircd.la
  CCLD     solanum
make[3]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ircd'
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ircd'
Making all in ssld
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ssld'
  CC       ssld.o
  CCLD     ssld
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ssld'
Making all in wsockd
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/wsockd'
  CC       wsockd.o
  CC       sha1.o
  CCLD     wsockd
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/wsockd'
Making all in authd
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/authd'
  CC       authd.o
  CC       dns.o
  CC       getaddrinfo.o
  CC       getnameinfo.o
  CC       notice.o
  CC       provider.o
  CC       res.o
  CC       reslib.o
  CC       reslist.o
  CC       providers/dnsbl.o
  CC       providers/ident.o
  CC       providers/rdns.o
  CC       providers/opm.o
  CCLD     authd
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/authd'
Making all in bandb
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/bandb'
  CC       bantool.o
  CC       rsdb_sqlite3.o
  CC       rsdb_snprintf.o
  CCLD     solanum-bantool
  CC       bandb.o
  CCLD     bandb
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/bandb'
Making all in tests
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
Making all in tools
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tools'
  CC       mkpasswd.o
  CCLD     solanum-mkpasswd
  CC       mkfingerprint.o
  CCLD     solanum-mkfingerprint
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tools'
Making all in modules
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/modules'
  CC       cap_account_tag.lo
  CCLD     cap_account_tag.la
  CC       cap_server_time.lo
  CCLD     cap_server_time.la
  CC       chm_nocolour.lo
  CCLD     chm_nocolour.la
  CC       chm_noctcp.lo
  CCLD     chm_noctcp.la
  CC       um_callerid.lo
  CCLD     um_callerid.la
  CC       um_regonlymsg.lo
  CCLD     um_regonlymsg.la
  CC       m_accept.lo
  CCLD     m_accept.la
  CC       m_admin.lo
  CCLD     m_admin.la
  CC       m_alias.lo
  CCLD     m_alias.la
  CC       m_away.lo
  CCLD     m_away.la
  CC       m_cap.lo
  CCLD     m_cap.la
  CC       m_capab.lo
  CCLD     m_capab.la
  CC       m_certfp.lo
  CCLD     m_certfp.la
  CC       m_challenge.lo
  CCLD     m_challenge.la
  CC       m_chghost.lo
  CCLD     m_chghost.la
  CC       m_close.lo
  CCLD     m_close.la
  CC       m_connect.lo
  CCLD     m_connect.la
  CC       m_dline.lo
  CCLD     m_dline.la
  CC       m_encap.lo
  CCLD     m_encap.la
  CC       m_etrace.lo
  CCLD     m_etrace.la
  CC       m_grant.lo
  CCLD     m_grant.la
  CC       m_help.lo
  CCLD     m_help.la
  CC       m_info.lo
  CCLD     m_info.la
  CC       m_invite.lo
  CCLD     m_invite.la
  CC       m_ison.lo
  CCLD     m_ison.la
  CC       m_kline.lo
  CCLD     m_kline.la
  CC       m_knock.lo
  CCLD     m_knock.la
  CC       m_links.lo
  CCLD     m_links.la
  CC       m_list.lo
  CCLD     m_list.la
  CC       m_lusers.lo
  CCLD     m_lusers.la
  CC       m_map.lo
  CCLD     m_map.la
  CC       m_monitor.lo
  CCLD     m_monitor.la
  CC       m_motd.lo
  CCLD     m_motd.la
  CC       m_names.lo
  CCLD     m_names.la
  CC       m_oper.lo
  CCLD     m_oper.la
  CC       m_operspy.lo
  CCLD     m_operspy.la
  CC       m_pass.lo
  CCLD     m_pass.la
  CC       m_ping.lo
  CCLD     m_ping.la
  CC       m_pong.lo
  CCLD     m_pong.la
  CC       m_post.lo
  CCLD     m_post.la
  CC       m_privs.lo
  CCLD     m_privs.la
  CC       m_rehash.lo
  CCLD     m_rehash.la
  CC       m_restart.lo
  CCLD     m_restart.la
  CC       m_resv.lo
  CCLD     m_resv.la
  CC       m_sasl.lo
  CCLD     m_sasl.la
  CC       m_scan.lo
  CCLD     m_scan.la
  CC       m_services.lo
  CCLD     m_services.la
  CC       m_set.lo
  CCLD     m_set.la
  CC       m_signon.lo
  CCLD     m_signon.la
  CC       m_snote.lo
  CCLD     m_snote.la
  CC       m_starttls.lo
  CCLD     m_starttls.la
  CC       m_stats.lo
  CCLD     m_stats.la
  CC       m_svinfo.lo
  CCLD     m_svinfo.la
  CC       m_tb.lo
  CCLD     m_tb.la
  CC       m_testline.lo
  CCLD     m_testline.la
  CC       m_testmask.lo
  CCLD     m_testmask.la
  CC       m_tginfo.lo
  CCLD     m_tginfo.la
  CC       m_time.lo
  CCLD     m_time.la
  CC       m_topic.lo
  CCLD     m_topic.la
  CC       m_trace.lo
  CCLD     m_trace.la
  CC       m_unreject.lo
  CCLD     m_unreject.la
  CC       m_user.lo
  CCLD     m_user.la
  CC       m_userhost.lo
  CCLD     m_userhost.la
  CC       m_users.lo
  CCLD     m_users.la
  CC       m_version.lo
  CCLD     m_version.la
  CC       m_wallops.lo
  CCLD     m_wallops.la
  CC       m_who.lo
  CCLD     m_who.la
  CC       m_whois.lo
  CCLD     m_whois.la
  CC       m_whowas.lo
  CCLD     m_whowas.la
  CC       m_xline.lo
  CCLD     m_xline.la
  CC       sno_routing.lo
  CCLD     sno_routing.la
  CC       core/m_ban.lo
  CCLD     core/m_ban.la
  CC       core/m_die.lo
  CCLD     core/m_die.la
  CC       core/m_error.lo
  CCLD     core/m_error.la
  CC       core/m_join.lo
  CCLD     core/m_join.la
  CC       core/m_kick.lo
  CCLD     core/m_kick.la
  CC       core/m_kill.lo
  CCLD     core/m_kill.la
  CC       core/m_message.lo
  CCLD     core/m_message.la
  CC       core/m_mode.lo
  CCLD     core/m_mode.la
  CC       core/m_modules.lo
  CCLD     core/m_modules.la
  CC       core/m_nick.lo
  CCLD     core/m_nick.la
  CC       core/m_part.lo
  CCLD     core/m_part.la
  CC       core/m_quit.lo
  CCLD     core/m_quit.la
  CC       core/m_server.lo
  CCLD     core/m_server.la
  CC       core/m_squit.lo
  CCLD     core/m_squit.la
  CC       core/m_identified.lo
  CCLD     core/m_identified.la
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/modules'
Making all in extensions
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/extensions'
  CC       chantype_dummy.lo
  CCLD     chantype_dummy.la
  CC       chm_adminonly.lo
  CCLD     chm_adminonly.la
  CC       chm_operonly.lo
  CCLD     chm_operonly.la
  CC       chm_insecure.lo
  CCLD     chm_insecure.la
  CC       chm_nonotice.lo
  CCLD     chm_nonotice.la
  CC       chm_operpeace.lo
  CCLD     chm_operpeace.la
  CC       chm_sslonly.lo
  CCLD     chm_sslonly.la
  CC       createauthonly.lo
  CCLD     createauthonly.la
  CC       createoperonly.lo
  CCLD     createoperonly.la
  CC       extb_account.lo
  CCLD     extb_account.la
  CC       extb_canjoin.lo
  CCLD     extb_canjoin.la
  CC       extb_channel.lo
  CCLD     extb_channel.la
  CC       extb_hostmask.lo
  CCLD     extb_hostmask.la
  CC       extb_oper.lo
  CCLD     extb_oper.la
  CC       extb_server.lo
  CCLD     extb_server.la
  CC       extb_ssl.lo
  CCLD     extb_ssl.la
  CC       extb_realname.lo
  CCLD     extb_realname.la
  CC       extb_usermode.lo
  CCLD     extb_usermode.la
  CC       extb_extgecos.lo
  CCLD     extb_extgecos.la
  CC       extb_combi.lo
  CCLD     extb_combi.la
  CC       force_user_invis.lo
  CCLD     force_user_invis.la
  CC       helpops.lo
  CCLD     helpops.la
  CC       hurt.lo
  CCLD     hurt.la
  CC       invite_notify.lo
  CCLD     invite_notify.la
  CC       ip_cloaking.lo
  CCLD     ip_cloaking.la
  CC       ip_cloaking_old.lo
  CCLD     ip_cloaking_old.la
  CC       ip_cloaking_3.0.lo
  CCLD     ip_cloaking_3.0.la
  CC       ip_cloaking_4.0.lo
  CCLD     ip_cloaking_4.0.la
  CC       override.lo
  CCLD     override.la
  CC       override_kick_immunity.lo
  CCLD     override_kick_immunity.la
  CC       restrict-unauthenticated.lo
  CCLD     restrict-unauthenticated.la
  CC       sno_channelcreate.lo
  CCLD     sno_channelcreate.la
  CC       sno_farconnect.lo
  CCLD     sno_farconnect.la
  CC       sno_globalkline.lo
  CCLD     sno_globalkline.la
  CC       sno_globalnickchange.lo
  CCLD     sno_globalnickchange.la
  CC       sno_globaloper.lo
  CCLD     sno_globaloper.la
  CC       umode_noctcp.lo
  CCLD     umode_noctcp.la
  CC       m_adminwall.lo
  CCLD     m_adminwall.la
  CC       m_echotags.lo
  CCLD     m_echotags.la
  CC       m_extendchans.lo
  CCLD     m_extendchans.la
  CC       m_findforwards.lo
  CCLD     m_findforwards.la
  CC       m_identify.lo
  CCLD     m_identify.la
  CC       m_locops.lo
  CCLD     m_locops.la
  CC       m_mkpasswd.lo
  CCLD     m_mkpasswd.la
  CC       m_ojoin.lo
  CCLD     m_ojoin.la
  CC       m_okick.lo
  CCLD     m_okick.la
  CC       m_omode.lo
  CCLD     m_omode.la
  CC       m_opme.lo
  CCLD     m_opme.la
  CC       m_sendbans.lo
  CCLD     m_sendbans.la
  CC       m_webirc.lo
  CCLD     m_webirc.la
  CC       m_remove.lo
  CCLD     m_remove.la
  CC       hide_uncommon_channels.lo
  CCLD     hide_uncommon_channels.la
  CC       no_kill_services.lo
  CCLD     no_kill_services.la
  CC       no_locops.lo
  CCLD     no_locops.la
  CC       no_oper_invis.lo
  CCLD     no_oper_invis.la
  CC       sasl_usercloak.lo
  CCLD     sasl_usercloak.la
  CC       drain.lo
  CCLD     drain.la
  CC       identify_msg.lo
  CCLD     identify_msg.la
  CC       cap_realhost.lo
  CCLD     cap_realhost.la
  CC       example_module.lo
  CCLD     example_module.la
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/extensions'
Making all in help
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/help'
building index files
/nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash: line 4: column: command not found
/nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash: line 4: column: command not found
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/help'
Making all in doc
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/doc'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/doc'
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source'
make[2]: Nothing to be done for 'all-am'.
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source'
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
check flags: SHELL=/nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash VERBOSE=y check
make  check-recursive
make[1]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source'
Making check in librb
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
make  check-recursive
make[3]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
Making check in src
make[4]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb/src'
make  check-am
make[5]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb/src'
make[5]: Nothing to be done for 'check-am'.
make[5]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb/src'
make[4]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb/src'
make[4]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
make[4]: Nothing to be done for 'check-am'.
make[4]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
make[3]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/librb'
Making check in ircd
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ircd'
make  check-am
make[3]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ircd'
make[3]: Nothing to be done for 'check-am'.
make[3]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ircd'
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ircd'
Making check in ssld
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ssld'
make[2]: Nothing to be done for 'check'.
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/ssld'
Making check in wsockd
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/wsockd'
make[2]: Nothing to be done for 'check'.
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/wsockd'
Making check in authd
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/authd'
make[2]: Nothing to be done for 'check'.
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/authd'
Making check in bandb
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/bandb'
make[2]: Nothing to be done for 'check'.
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/bandb'
Making check in tests
make[2]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
make  runtests chmode1 match1 msgbuf_parse1 msgbuf_unparse1 hostmask1 rb_dictionary1 rb_snprintf_append1 rb_snprintf_try_append1 sasl_abort1 send1 send_multiline1 serv_connect1 substitution1 tap/libtap.a libutil.a
make[3]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
  CC       runtests-runtests.o
  CC       ircd_util.o
  CC       client_util.o
  AR       libutil.a
  CC       tap/basic.o
  CC       tap/float.o
  AR       tap/libtap.a
  CCLD     runtests
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       chmode1.o
  CCLD     chmode1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       match1.o
  CCLD     match1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       msgbuf_parse1.o
  CCLD     msgbuf_parse1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       msgbuf_unparse1.o
  CCLD     msgbuf_unparse1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       hostmask1.o
  CCLD     hostmask1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       rb_dictionary1.o
  CCLD     rb_dictionary1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       rb_snprintf_append1.o
  CCLD     rb_snprintf_append1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       rb_snprintf_try_append1.o
  CCLD     rb_snprintf_try_append1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       sasl_abort1.o
  CCLD     sasl_abort1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       send1.o
  CCLD     send1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       send_multiline1.o
  CCLD     send_multiline1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       serv_connect1.o
  CCLD     serv_connect1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
  CC       substitution1.o
  CCLD     substitution1
libtool: warning: '-no-install' is ignored for x86_64-apple-darwin19.6.0
libtool: warning: assuming '-no-fast-install' instead
make[3]: 'tap/libtap.a' is up to date.
make[3]: 'libutil.a' is up to date.
make[3]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
make  check-local
make[3]: Entering directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
printf '%s\n' runtests chmode1 match1 msgbuf_parse1 msgbuf_unparse1 hostmask1 rb_dictionary1 rb_snprintf_append1 rb_snprintf_try_append1 sasl_abort1 send1 send_multiline1 serv_connect1 substitution1 | sed '/^runtests$/d' > TESTS
rm -rf runtime/modules && mkdir -p runtime/modules/autoload
for f in ../modules/core/.libs/*.so; do ln -s "../../../modules/core/.libs/${f##*/}" "runtime/modules/${f##*/}"; done
for f in ../modules/.libs/*.so; do ln -s "../../../../modules/.libs/${f##*/}" "runtime/modules/autoload/${f##*/}"; done
ASAN_OPTIONS=":detect_leaks=false" ./runtests -l /private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests/TESTS

Running all tests listed in TESTS.  If any tests fail, run the failing
test program with runtests -o to see more details.

chmode1.........................1/?   2/?   3/?   4/?   5/?   6/?   7/?   ok
match1..........................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    22/?    23/?    ok
msgbuf_parse1...................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    22/?    23/?    24/?    25/?    26/?    27/?    28/?    29/?    30/?    31/?    32/?    33/?    34/?    35/?    36/?    37/?    38/?    39/?    40/?    41/?    42/?    43/?    44/?    45/?    46/?    47/?    48/?    49/?    50/?    51/?    52/?    53/?    54/?    55/?    56/?    57/?    58/?    59/?    60/?    61/?    62/?    63/?    64/?    65/?    66/?    67/?    68/?    69/?    70/?    71/?    72/?    73/?    74/?    75/?    76/?    77/?    78/?    79/?    80/?    81/?    82/?    83/?    84/?    85/?    86/?    87/?    88/?    89/?    90/?    91/?    92/?    93/?    94/?    95/?    96/?    97/?    98/?    99/?    100/?     101/?     102/?     103/?     104/?     105/?     106/?     107/?     108/?     109/?     110/?     111/?     112/?     113/?     114/?     115/?     116/?     117/?     118/?     119/?     120/?     121/?     122/?     123/?     124/?     125/?     126/?     127/?     128/?     129/?     130/?     131/?     132/?     133/?     134/?     135/?     136/?     137/?     138/?     139/?     140/?     141/?     142/?     143/?     144/?     145/?     146/?     147/?     148/?     149/?     150/?     151/?     152/?     153/?     154/?     155/?     156/?     157/?     158/?     159/?     160/?     161/?     162/?     163/?     164/?     165/?     166/?     167/?     168/?     169/?     170/?     171/?     172/?     173/?     174/?     175/?     176/?     177/?     178/?     179/?     180/?     181/?     182/?     183/?     184/?     185/?     186/?     187/?     188/?     189/?     190/?     191/?     192/?     193/?     194/?     195/?     196/?     197/?     198/?     199/?     200/?     201/?     202/?     203/?     204/?     205/?     206/?     207/?     208/?     209/?     210/?     211/?     212/?     213/?     214/?     215/?     216/?     217/?     218/?     219/?     220/?     221/?     222/?     223/?     224/?     225/?     226/?     227/?     228/?     229/?     230/?     231/?     232/?     233/?     234/?     235/?     236/?     237/?     238/?     239/?     240/?     241/?     242/?     243/?     244/?     245/?     246/?     247/?     248/?     249/?     250/?     251/?     252/?     253/?     254/?     255/?     256/?     257/?     258/?     259/?     260/?     261/?     262/?     263/?     264/?     265/?     266/?     267/?     268/?     269/?     270/?     271/?     272/?     273/?     274/?     275/?     276/?     277/?     278/?     279/?     280/?     281/?     282/?     283/?     284/?     285/?     286/?     287/?     288/?     289/?     290/?     291/?     292/?     293/?     294/?     295/?     296/?     297/?     298/?     299/?     300/?     301/?     302/?     303/?     304/?     305/?     306/?     307/?     308/?     309/?     310/?     311/?     312/?     313/?     314/?     315/?     316/?     317/?     318/?     319/?     320/?     321/?     322/?     323/?     324/?     325/?     326/?     327/?     328/?     329/?     330/?     331/?     332/?     333/?     334/?     335/?     336/?     337/?     338/?     339/?     340/?     341/?     342/?     343/?     344/?     345/?     346/?     347/?     348/?     349/?     350/?     351/?     352/?     353/?     354/?     355/?     356/?     357/?     358/?     359/?     360/?     361/?     362/?     363/?     364/?     365/?     366/?     367/?     368/?     369/?     370/?     371/?     372/?     373/?     374/?     375/?     376/?     377/?     378/?     379/?     380/?     381/?     382/?     383/?     384/?     385/?     386/?     387/?     388/?     389/?     390/?     391/?     392/?     393/?     394/?     395/?     396/?     397/?     398/?     399/?     400/?     401/?     402/?     403/?     404/?     405/?     406/?     407/?     408/?     409/?     410/?     411/?     412/?     413/?     414/?     415/?     416/?     417/?     418/?     419/?     420/?     421/?     422/?     423/?     424/?     425/?     426/?     427/?     428/?     429/?     430/?     431/?     432/?     433/?     434/?     435/?     436/?     437/?     438/?     439/?     440/?     441/?     442/?     443/?     444/?     445/?     446/?     447/?     448/?     449/?     450/?     451/?     452/?     453/?     454/?     455/?     456/?     457/?     458/?     459/?     460/?     461/?     462/?     463/?     464/?     465/?     466/?     467/?     468/?     469/?     470/?     471/?     472/?     473/?     474/?     475/?     476/?     477/?     478/?     479/?     480/?     481/?     482/?     483/?     484/?     485/?     486/?     487/?     488/?     489/?     490/?     491/?     492/?     493/?     494/?     495/?     496/?     497/?     498/?     499/?     500/?     501/?     502/?     503/?     504/?     505/?     506/?     507/?     508/?     509/?     510/?     511/?     512/?     513/?     514/?     515/?     516/?     517/?     518/?     519/?     520/?     521/?     522/?     523/?     524/?     525/?     526/?     527/?     528/?     529/?     530/?     531/?     532/?     533/?     534/?     535/?     536/?     537/?     538/?     539/?     540/?     541/?     542/?     543/?     544/?     545/?     546/?     547/?     548/?     549/?     550/?     551/?     552/?     553/?     554/?     555/?     556/?     557/?     558/?     559/?     560/?     561/?     562/?     563/?     564/?     565/?     566/?     567/?     568/?     569/?     570/?     571/?     572/?     573/?     574/?     575/?     576/?     577/?     578/?     579/?     580/?     581/?     582/?     583/?     584/?     585/?     586/?     587/?     588/?     589/?     590/?     591/?     592/?     593/?     594/?     595/?     596/?     597/?     598/?     599/?     600/?     601/?     602/?     603/?     604/?     605/?     606/?     607/?     608/?     609/?     610/?     611/?     612/?     613/?     614/?     615/?     616/?     617/?     618/?     619/?     620/?     621/?     622/?     623/?     624/?     625/?     626/?     627/?     628/?     629/?     630/?     631/?     632/?     633/?     634/?     635/?     636/?     637/?     638/?     639/?     640/?     641/?     642/?     643/?     644/?     645/?     646/?     647/?     648/?     649/?     650/?     651/?     652/?     653/?     654/?     655/?     656/?     657/?     658/?     659/?     660/?     661/?     662/?     663/?     664/?     665/?     666/?     667/?     668/?     669/?     670/?     671/?     672/?     673/?     674/?     675/?     676/?     677/?     678/?     679/?     680/?     681/?     682/?     683/?     684/?     685/?     686/?     687/?     688/?     689/?     690/?     691/?     692/?     693/?     694/?     695/?     696/?     697/?     698/?     699/?     700/?     701/?     702/?     703/?     704/?     705/?     706/?     707/?     708/?     709/?     710/?     711/?     712/?     713/?     714/?     715/?     716/?     717/?     718/?     719/?     720/?     721/?     722/?     723/?     724/?     725/?     726/?     727/?     728/?     729/?     730/?     731/?     732/?     733/?     734/?     735/?     736/?     737/?     738/?     739/?     740/?     741/?     742/?     743/?     744/?     745/?     746/?     747/?     748/?     749/?     750/?     751/?     752/?     753/?     754/?     755/?     756/?     757/?     758/?     759/?     760/?     761/?     762/?     763/?     764/?     765/?     766/?     767/?     768/?     769/?     770/?     771/?     772/?     773/?     774/?     775/?     776/?     777/?     778/?     779/?     780/?     781/?     782/?     783/?     784/?     785/?     786/?     787/?     788/?     789/?     790/?     791/?     792/?     793/?     794/?     795/?     796/?     797/?     798/?     799/?     800/?     801/?     802/?     803/?     804/?     805/?     806/?     807/?     808/?     809/?     810/?     811/?     812/?     813/?     814/?     815/?     816/?     817/?     818/?     819/?     820/?     821/?     822/?     823/?     824/?     825/?     826/?     827/?     828/?     829/?     830/?     831/?     832/?     833/?     834/?     835/?     836/?     837/?     838/?     839/?     840/?     841/?     842/?     843/?     844/?     845/?     846/?     847/?     848/?     849/?     850/?     851/?     852/?     853/?     854/?     855/?     856/?     857/?     858/?     859/?     860/?     861/?     862/?     863/?     864/?     865/?     866/?     867/?     868/?     869/?     870/?     871/?     872/?     873/?     874/?     875/?     876/?     877/?     878/?     879/?     880/?     881/?     882/?     883/?     884/?     885/?     886/?     887/?     888/?     889/?     890/?     891/?     892/?     893/?     894/?     895/?     896/?     897/?     898/?     899/?     900/?     901/?     902/?     903/?     904/?     905/?     906/?     907/?     908/?     909/?     910/?     911/?     912/?     913/?     914/?     915/?     916/?     917/?     918/?     919/?     920/?     921/?     922/?     923/?     924/?     925/?     926/?     927/?     928/?     929/?     930/?     931/?     932/?     933/?     934/?     935/?     936/?     937/?     938/?     939/?     940/?     941/?     942/?     943/?     944/?     945/?     946/?     947/?     948/?     949/?     950/?     951/?     952/?     953/?     954/?     955/?     956/?     957/?     958/?     959/?     960/?     961/?     962/?     963/?     964/?     965/?     966/?     967/?     968/?     969/?     970/?     971/?     972/?     973/?     974/?     975/?     976/?     977/?     978/?     979/?     980/?     981/?     982/?     983/?     984/?     985/?     986/?     987/?     988/?     989/?     990/?     991/?     992/?     993/?     994/?     995/?     996/?     997/?     998/?     999/?     1000/?      1001/?      1002/?      1003/?      1004/?      1005/?      1006/?      1007/?      1008/?      1009/?      1010/?      1011/?      1012/?      1013/?      1014/?      1015/?      1016/?      1017/?      1018/?      1019/?      1020/?      1021/?      1022/?      1023/?      1024/?      1025/?      1026/?      1027/?      1028/?      1029/?      1030/?      1031/?      1032/?      1033/?      1034/?      1035/?      1036/?      1037/?      1038/?      1039/?      1040/?      1041/?      1042/?      1043/?      1044/?      1045/?      1046/?      1047/?      1048/?      1049/?      1050/?      1051/?      1052/?      1053/?      1054/?      1055/?      1056/?      1057/?      1058/?      1059/?      1060/?      1061/?      1062/?      1063/?      1064/?      1065/?      1066/?      1067/?      1068/?      1069/?      1070/?      1071/?      1072/?      1073/?      1074/?      1075/?      1076/?      1077/?      1078/?      1079/?      1080/?      1081/?      1082/?      1083/?      1084/?      1085/?      1086/?      1087/?      1088/?      1089/?      1090/?      1091/?      1092/?      1093/?      1094/?      1095/?      1096/?      1097/?      1098/?      1099/?      1100/?      1101/?      1102/?      1103/?      1104/?      1105/?      1106/?      1107/?      1108/?      1109/?      1110/?      1111/?      1112/?      1113/?      1114/?      1115/?      1116/?      1117/?      1118/?      1119/?      1120/?      1121/?      1122/?      1123/?      1124/?      1125/?      1126/?      1127/?      1128/?      1129/?      1130/?      1131/?      1132/?      1133/?      1134/?      1135/?      1136/?      1137/?      1138/?      1139/?      1140/?      1141/?      1142/?      1143/?      1144/?      1145/?      1146/?      1147/?      1148/?      1149/?      1150/?      1151/?      1152/?      1153/?      1154/?      1155/?      1156/?      1157/?      1158/?      1159/?      1160/?      1161/?      1162/?      1163/?      1164/?      1165/?      1166/?      1167/?      1168/?      1169/?      1170/?      1171/?      1172/?      1173/?      1174/?      1175/?      1176/?      1177/?      1178/?      1179/?      1180/?      1181/?      1182/?      1183/?      1184/?      1185/?      1186/?      1187/?      1188/?      1189/?      1190/?      1191/?      1192/?      1193/?      1194/?      1195/?      1196/?      1197/?      1198/?      1199/?      1200/?      1201/?      1202/?      1203/?      1204/?      1205/?      1206/?      1207/?      1208/?      1209/?      1210/?      1211/?      1212/?      1213/?      1214/?      1215/?      1216/?      1217/?      1218/?      1219/?      1220/?      1221/?      1222/?      1223/?      1224/?      1225/?      1226/?      1227/?      1228/?      1229/?      1230/?      1231/?      1232/?      1233/?      1234/?      1235/?      1236/?      1237/?      1238/?      1239/?      1240/?      1241/?      1242/?      1243/?      1244/?      1245/?      1246/?      1247/?      1248/?      1249/?      1250/?      1251/?      1252/?      1253/?      1254/?      1255/?      1256/?      1257/?      1258/?      1259/?      1260/?      1261/?      1262/?      1263/?      1264/?      1265/?      1266/?      1267/?      1268/?      1269/?      1270/?      1271/?      1272/?      1273/?      1274/?      1275/?      1276/?      1277/?      1278/?      1279/?      1280/?      1281/?      1282/?      1283/?      1284/?      1285/?      1286/?      1287/?      1288/?      1289/?      1290/?      1291/?      1292/?      1293/?      1294/?      1295/?      1296/?      1297/?      1298/?      1299/?      1300/?      1301/?      1302/?      1303/?      1304/?      1305/?      1306/?      1307/?      1308/?      1309/?      1310/?      1311/?      1312/?      1313/?      1314/?      1315/?      1316/?      1317/?      1318/?      1319/?      1320/?      1321/?      1322/?      1323/?      1324/?      1325/?      1326/?      1327/?      1328/?      1329/?      1330/?      1331/?      1332/?      1333/?      1334/?      1335/?      1336/?      1337/?      1338/?      1339/?      1340/?      1341/?      1342/?      1343/?      1344/?      1345/?      1346/?      1347/?      1348/?      1349/?      1350/?      1351/?      1352/?      1353/?      1354/?      1355/?      1356/?      1357/?      1358/?      1359/?      1360/?      1361/?      1362/?      1363/?      1364/?      1365/?      1366/?      1367/?      1368/?      1369/?      1370/?      1371/?      1372/?      1373/?      1374/?      1375/?      1376/?      1377/?      1378/?      1379/?      1380/?      1381/?      1382/?      1383/?      1384/?      1385/?      1386/?      1387/?      1388/?      1389/?      1390/?      1391/?      1392/?      1393/?      1394/?      1395/?      1396/?      1397/?      1398/?      1399/?      1400/?      1401/?      1402/?      1403/?      1404/?      1405/?      1406/?      1407/?      1408/?      1409/?      1410/?      1411/?      1412/?      1413/?      1414/?      1415/?      1416/?      1417/?      1418/?      1419/?      1420/?      1421/?      1422/?      1423/?      1424/?      1425/?      1426/?      1427/?      1428/?      1429/?      1430/?      1431/?      1432/?      1433/?      1434/?      1435/?      1436/?      1437/?      1438/?      1439/?      1440/?      1441/?      1442/?      1443/?      1444/?      1445/?      1446/?      1447/?      1448/?      1449/?      1450/?      1451/?      1452/?      1453/?      1454/?      1455/?      1456/?      1457/?      1458/?      1459/?      1460/?      1461/?      1462/?      1463/?      1464/?      1465/?      1466/?      1467/?      1468/?      1469/?      1470/?      1471/?      1472/?      1473/?      1474/?      1475/?      1476/?      1477/?      1478/?      1479/?      1480/?      1481/?      1482/?      1483/?      1484/?      1485/?      1486/?      1487/?      1488/?      1489/?      1490/?      1491/?      1492/?      1493/?      1494/?      1495/?      1496/?      1497/?      1498/?      1499/?      1500/?      1501/?      1502/?      1503/?      1504/?      1505/?      1506/?      1507/?      1508/?      1509/?      1510/?      1511/?      1512/?      1513/?      1514/?      1515/?      1516/?      1517/?      1518/?      1519/?      1520/?      1521/?      1522/?      1523/?      1524/?      1525/?      1526/?      1527/?      1528/?      1529/?      1530/?      1531/?      1532/?      1533/?      1534/?      1535/?      1536/?      1537/?      1538/?      1539/?      1540/?      1541/?      1542/?      1543/?      1544/?      1545/?      1546/?      1547/?      1548/?      1549/?      1550/?      1551/?      1552/?      1553/?      1554/?      1555/?      1556/?      1557/?      1558/?      1559/?      1560/?      1561/?      1562/?      1563/?      1564/?      1565/?      1566/?      1567/?      1568/?      1569/?      1570/?      1571/?      1572/?      1573/?      1574/?      1575/?      1576/?      1577/?      1578/?      1579/?      1580/?      1581/?      1582/?      1583/?      1584/?      1585/?      1586/?      1587/?      1588/?      1589/?      1590/?      1591/?      1592/?      1593/?      1594/?      1595/?      1596/?      1597/?      1598/?      1599/?      1600/?      1601/?      1602/?      1603/?      1604/?      1605/?      1606/?      1607/?      1608/?      1609/?      1610/?      1611/?      1612/?      1613/?      1614/?      1615/?      1616/?      1617/?      1618/?      1619/?      1620/?      1621/?      1622/?      1623/?      1624/?      1625/?      1626/?      1627/?      1628/?      1629/?      1630/?      1631/?      1632/?      1633/?      1634/?      1635/?      1636/?      1637/?      1638/?      1639/?      1640/?      1641/?      1642/?      1643/?      1644/?      1645/?      1646/?      1647/?      1648/?      1649/?      1650/?      1651/?      1652/?      1653/?      1654/?      1655/?      1656/?      1657/?      1658/?      1659/?      1660/?      1661/?      1662/?      1663/?      1664/?      1665/?      1666/?      1667/?      1668/?      1669/?      1670/?      1671/?      1672/?      1673/?      1674/?      1675/?      1676/?      1677/?      1678/?      1679/?      1680/?      1681/?      1682/?      1683/?      1684/?      1685/?      1686/?      1687/?      1688/?      1689/?      1690/?      1691/?      1692/?      1693/?      1694/?      1695/?      ok
msgbuf_unparse1.................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    22/?    23/?    24/?    25/?    26/?    27/?    28/?    29/?    30/?    31/?    32/?    33/?    34/?    35/?    36/?    37/?    38/?    39/?    40/?    41/?    42/?    43/?    44/?    45/?    46/?    47/?    48/?    49/?    50/?    51/?    52/?    53/?    54/?    55/?    56/?    57/?    58/?    59/?    60/?    61/?    62/?    63/?    64/?    65/?    66/?    67/?    68/?    69/?    70/?    71/?    72/?    73/?    74/?    75/?    76/?    77/?    78/?    79/?    80/?    81/?    82/?    83/?    84/?    85/?    86/?    87/?    88/?    89/?    90/?    91/?    92/?    93/?    94/?    95/?    96/?    97/?    98/?    99/?    100/?     101/?     102/?     103/?     104/?     105/?     106/?     107/?     108/?     109/?     110/?     111/?     112/?     113/?     114/?     115/?     116/?     117/?     118/?     119/?     120/?     121/?     122/?     123/?     124/?     125/?     126/?     127/?     128/?     129/?     130/?     131/?     132/?     133/?     134/?     135/?     136/?     137/?     138/?     139/?     140/?     141/?     142/?     143/?     144/?     145/?     146/?     147/?     148/?     149/?     150/?     151/?     152/?     153/?     154/?     155/?     156/?     157/?     158/?     159/?     160/?     161/?     162/?     163/?     164/?     165/?     166/?     167/?     168/?     169/?     170/?     171/?     172/?     173/?     174/?     175/?     176/?     177/?     178/?     179/?     180/?     181/?     182/?     183/?     184/?     185/?     186/?     187/?     188/?     189/?     190/?     191/?     192/?     193/?     194/?     195/?     196/?     197/?     198/?     199/?     200/?     201/?     202/?     203/?     204/?     205/?     206/?     207/?     208/?     209/?     210/?     211/?     212/?     213/?     214/?     215/?     216/?     217/?     218/?     219/?     220/?     221/?     222/?     223/?     224/?     225/?     226/?     227/?     228/?     229/?     230/?     231/?     232/?     233/?     234/?     235/?     236/?     237/?     238/?     239/?     240/?     241/?     242/?     243/?     244/?     245/?     246/?     247/?     248/?     249/?     250/?     251/?     252/?     253/?     254/?     255/?     256/?     257/?     258/?     259/?     260/?     261/?     262/?     263/?     264/?     265/?     266/?     267/?     268/?     269/?     270/?     271/?     272/?     273/?     274/?     275/?     276/?     277/?     278/?     279/?     280/?     281/?     282/?     283/?     284/?     285/?     286/?     287/?     288/?     289/?     290/?     291/?     292/?     293/?     294/?     295/?     296/?     297/?     298/?     299/?     300/?     301/?     302/?     303/?     304/?     305/?     306/?     307/?     308/?     309/?     310/?     311/?     312/?     313/?     314/?     315/?     316/?     317/?     318/?     319/?     320/?     321/?     322/?     323/?     324/?     325/?     326/?     327/?     328/?     329/?     330/?     331/?     332/?     333/?     334/?     335/?     336/?     337/?     338/?     339/?     340/?     341/?     342/?     343/?     344/?     345/?     346/?     347/?     348/?     349/?     350/?     351/?     352/?     353/?     354/?     355/?     FAILED 343, 349, 351, 355
hostmask1.......................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    22/?    23/?    24/?    25/?    26/?    27/?    28/?    29/?    30/?    31/?    32/?    33/?    34/?    35/?    36/?    37/?    38/?    39/?    40/?    ok
rb_dictionary1..................1/?   2/?   ok
rb_snprintf_append1.............1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    ok
rb_snprintf_try_append1.........1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    ok
sasl_abort1.....................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    22/?    23/?    24/?    25/?    26/?    27/?    28/?    29/?    30/?    31/?    32/?    33/?    34/?    35/?    36/?    37/?    38/?    39/?    40/?    41/?    42/?    43/?    44/?    45/?    46/?    47/?    48/?    49/?    50/?    51/?    52/?    53/?    54/?    55/?    56/?    57/?    58/?    59/?    60/?    61/?    62/?    63/?    64/?    65/?    66/?    67/?    68/?    69/?    70/?    71/?    72/?    73/?    74/?    75/?    76/?    77/?    78/?    79/?    80/?    81/?    82/?    83/?    84/?    85/?    86/?    87/?    88/?    89/?    90/?    91/?    92/?    93/?    94/?    95/?    96/?    97/?    98/?    99/?    100/?     101/?     102/?     103/?     104/?     105/?     106/?     107/?     108/?     109/?     110/?     111/?     112/?     113/?     114/?     115/?     116/?     117/?     118/?     ok
send1...........................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    22/?    23/?    24/?    25/?    26/?    27/?    28/?    29/?    30/?    31/?    32/?    33/?    34/?    35/?    36/?    37/?    38/?    39/?    40/?    41/?    42/?    43/?    44/?    45/?    46/?    47/?    48/?    49/?    50/?    51/?    52/?    53/?    54/?    55/?    56/?    57/?    58/?    59/?    60/?    61/?    62/?    63/?    64/?    65/?    66/?    67/?    68/?    69/?    70/?    71/?    72/?    73/?    74/?    75/?    76/?    77/?    78/?    79/?    80/?    81/?    82/?    83/?    84/?    85/?    86/?    87/?    88/?    89/?    90/?    91/?    92/?    93/?    94/?    95/?    96/?    97/?    98/?    99/?    100/?     101/?     102/?     103/?     104/?     105/?     106/?     107/?     108/?     109/?     110/?     111/?     112/?     113/?     114/?     115/?     116/?     117/?     118/?     119/?     120/?     121/?     122/?     123/?     124/?     125/?     126/?     127/?     128/?     129/?     130/?     131/?     132/?     133/?     134/?     135/?     136/?     137/?     138/?     139/?     140/?     141/?     142/?     143/?     144/?     145/?     146/?     147/?     148/?     149/?     150/?     151/?     152/?     153/?     154/?     155/?     156/?     157/?     158/?     159/?     160/?     161/?     162/?     163/?     164/?     165/?     166/?     167/?     168/?     169/?     170/?     171/?     172/?     173/?     174/?     175/?     176/?     177/?     178/?     179/?     180/?     181/?     182/?     183/?     184/?     185/?     186/?     187/?     188/?     189/?     190/?     191/?     192/?     193/?     194/?     195/?     196/?     197/?     198/?     199/?     200/?     201/?     202/?     203/?     204/?     205/?     206/?     207/?     208/?     209/?     210/?     211/?     212/?     213/?     214/?     215/?     216/?     217/?     218/?     219/?     220/?     221/?     222/?     223/?     224/?     225/?     226/?     227/?     228/?     229/?     230/?     231/?     232/?     233/?     234/?     235/?     236/?     237/?     238/?     239/?     240/?     241/?     242/?     243/?     244/?     245/?     246/?     247/?     248/?     249/?     250/?     251/?     252/?     253/?     254/?     255/?     256/?     257/?     258/?     259/?     260/?     261/?     262/?     263/?     264/?     265/?     266/?     267/?     268/?     269/?     270/?     271/?     272/?     273/?     274/?     275/?     276/?     277/?     278/?     279/?     280/?     281/?     282/?     283/?     284/?     285/?     286/?     287/?     288/?     289/?     290/?     291/?     292/?     293/?     294/?     295/?     296/?     297/?     298/?     299/?     300/?     301/?     302/?     303/?     304/?     305/?     306/?     307/?     308/?     309/?     310/?     311/?     312/?     313/?     314/?     315/?     316/?     317/?     318/?     319/?     320/?     321/?     322/?     323/?     324/?     325/?     326/?     327/?     328/?     329/?     330/?     331/?     332/?     333/?     334/?     335/?     336/?     337/?     338/?     339/?     340/?     341/?     342/?     343/?     344/?     345/?     346/?     347/?     348/?     349/?     350/?     351/?     352/?     353/?     354/?     355/?     356/?     357/?     358/?     359/?     360/?     361/?     362/?     363/?     364/?     365/?     366/?     367/?     368/?     369/?     370/?     371/?     372/?     373/?     374/?     375/?     376/?     377/?     378/?     379/?     380/?     381/?     382/?     383/?     384/?     385/?     386/?     387/?     388/?     389/?     390/?     391/?     392/?     393/?     394/?     395/?     396/?     397/?     398/?     399/?     400/?     401/?     402/?     403/?     404/?     405/?     406/?     407/?     408/?     409/?     410/?     411/?     412/?     413/?     414/?     415/?     416/?     417/?     418/?     419/?     420/?     421/?     422/?     423/?     424/?     425/?     426/?     427/?     428/?     429/?     430/?     431/?     432/?     433/?     434/?     435/?     436/?     437/?     438/?     439/?     440/?     441/?     442/?     443/?     444/?     445/?     446/?     447/?     448/?     449/?     450/?     451/?     452/?     453/?     454/?     455/?     456/?     457/?     458/?     459/?     460/?     461/?     462/?     463/?     464/?     465/?     466/?     467/?     468/?     469/?     470/?     471/?     472/?     473/?     474/?     475/?     476/?     477/?     478/?     479/?     480/?     481/?     482/?     483/?     484/?     485/?     486/?     487/?     488/?     489/?     490/?     491/?     492/?     493/?     494/?     495/?     496/?     497/?     498/?     499/?     500/?     501/?     502/?     503/?     504/?     505/?     506/?     507/?     508/?     509/?     510/?     511/?     512/?     513/?     514/?     515/?     516/?     517/?     518/?     519/?     520/?     521/?     522/?     523/?     524/?     525/?     526/?     527/?     528/?     529/?     530/?     531/?     532/?     533/?     534/?     535/?     536/?     537/?     538/?     539/?     540/?     541/?     542/?     543/?     544/?     545/?     546/?     547/?     548/?     549/?     550/?     551/?     552/?     553/?     554/?     555/?     556/?     557/?     558/?     559/?     560/?     561/?     562/?     563/?     564/?     565/?     566/?     567/?     568/?     569/?     570/?     571/?     572/?     573/?     574/?     575/?     576/?     577/?     578/?     579/?     580/?     581/?     582/?     583/?     584/?     585/?     586/?     587/?     588/?     589/?     590/?     591/?     592/?     593/?     594/?     595/?     596/?     597/?     598/?     599/?     600/?     601/?     602/?     603/?     604/?     605/?     606/?     607/?     608/?     609/?     610/?     611/?     612/?     613/?     614/?     615/?     616/?     617/?     618/?     619/?     620/?     621/?     622/?     623/?     624/?     625/?     626/?     627/?     628/?     629/?     630/?     631/?     632/?     633/?     634/?     635/?     636/?     637/?     638/?     639/?     640/?     641/?     642/?     643/?     644/?     645/?     646/?     647/?     648/?     649/?     650/?     651/?     652/?     653/?     654/?     655/?     656/?     657/?     658/?     659/?     660/?     661/?     662/?     663/?     664/?     665/?     666/?     667/?     668/?     669/?     670/?     671/?     672/?     673/?     674/?     675/?     676/?     677/?     678/?     679/?     680/?     681/?     682/?     683/?     684/?     685/?     686/?     687/?     688/?     689/?     690/?     691/?     692/?     693/?     694/?     695/?     696/?     697/?     698/?     699/?     700/?     701/?     702/?     703/?     704/?     705/?     706/?     707/?     708/?     709/?     710/?     711/?     712/?     713/?     714/?     715/?     716/?     717/?     718/?     719/?     720/?     721/?     722/?     723/?     724/?     725/?     726/?     727/?     728/?     729/?     730/?     731/?     732/?     733/?     734/?     735/?     736/?     737/?     738/?     739/?     740/?     741/?     742/?     743/?     744/?     745/?     746/?     747/?     748/?     749/?     750/?     751/?     752/?     753/?     754/?     755/?     756/?     757/?     758/?     759/?     760/?     761/?     762/?     763/?     764/?     765/?     766/?     767/?     768/?     769/?     770/?     771/?     772/?     773/?     774/?     775/?     776/?     777/?     778/?     779/?     780/?     781/?     782/?     783/?     784/?     785/?     786/?     787/?     788/?     789/?     790/?     791/?     792/?     793/?     794/?     795/?     796/?     797/?     798/?     799/?     800/?     801/?     802/?     803/?     804/?     805/?     806/?     807/?     808/?     809/?     810/?     811/?     812/?     813/?     814/?     815/?     816/?     817/?     818/?     819/?     820/?     821/?     822/?     823/?     824/?     825/?     826/?     827/?     828/?     829/?     830/?     831/?     832/?     833/?     834/?     835/?     836/?     837/?     838/?     839/?     840/?     841/?     842/?     843/?     844/?     845/?     846/?     847/?     848/?     849/?     850/?     851/?     852/?     853/?     854/?     855/?     856/?     857/?     858/?     859/?     860/?     861/?     862/?     863/?     864/?     865/?     866/?     867/?     868/?     869/?     870/?     871/?     872/?     873/?     874/?     875/?     876/?     877/?     878/?     879/?     880/?     881/?     882/?     883/?     884/?     885/?     886/?     887/?     888/?     889/?     890/?     891/?     892/?     893/?     894/?     895/?     896/?     897/?     898/?     899/?     900/?     901/?     902/?     903/?     904/?     905/?     906/?     907/?     908/?     909/?     910/?     911/?     912/?     913/?     914/?     915/?     916/?     917/?     918/?     919/?     920/?     921/?     922/?     923/?     924/?     925/?     926/?     927/?     928/?     929/?     930/?     931/?     932/?     933/?     934/?     935/?     936/?     937/?     938/?     939/?     940/?     941/?     942/?     943/?     944/?     945/?     946/?     947/?     948/?     949/?     950/?     951/?     952/?     953/?     954/?     955/?     956/?     957/?     958/?     959/?     960/?     961/?     962/?     963/?     964/?     965/?     966/?     967/?     968/?     969/?     970/?     971/?     972/?     973/?     974/?     975/?     976/?     977/?     978/?     979/?     980/?     981/?     982/?     983/?     984/?     985/?     986/?     987/?     988/?     989/?     990/?     991/?     992/?     993/?     994/?     995/?     996/?     997/?     998/?     999/?     1000/?      1001/?      1002/?      1003/?      1004/?      1005/?      1006/?      1007/?      1008/?      1009/?      1010/?      1011/?      1012/?      1013/?      1014/?      1015/?      1016/?      1017/?      1018/?      1019/?      1020/?      1021/?      1022/?      1023/?      1024/?      1025/?      1026/?      1027/?      1028/?      1029/?      1030/?      1031/?      1032/?      1033/?      1034/?      1035/?      1036/?      1037/?      1038/?      1039/?      1040/?      1041/?      1042/?      1043/?      1044/?      1045/?      1046/?      1047/?      1048/?      1049/?      1050/?      1051/?      1052/?      1053/?      1054/?      1055/?      1056/?      1057/?      1058/?      1059/?      1060/?      1061/?      1062/?      1063/?      1064/?      1065/?      1066/?      1067/?      1068/?      1069/?      1070/?      1071/?      1072/?      1073/?      1074/?      1075/?      1076/?      1077/?      1078/?      1079/?      1080/?      1081/?      1082/?      1083/?      1084/?      1085/?      1086/?      1087/?      1088/?      1089/?      1090/?      1091/?      1092/?      1093/?      1094/?      1095/?      1096/?      1097/?      1098/?      1099/?      1100/?      1101/?      1102/?      1103/?      1104/?      1105/?      1106/?      1107/?      1108/?      1109/?      1110/?      1111/?      1112/?      1113/?      1114/?      1115/?      1116/?      1117/?      1118/?      1119/?      1120/?      1121/?      1122/?      1123/?      1124/?      1125/?      1126/?      1127/?      1128/?      1129/?      1130/?      1131/?      1132/?      1133/?      1134/?      1135/?      1136/?      1137/?      1138/?      1139/?      1140/?      1141/?      1142/?      1143/?      1144/?      1145/?      1146/?      1147/?      1148/?      1149/?      1150/?      1151/?      1152/?      1153/?      1154/?      1155/?      1156/?      1157/?      1158/?      1159/?      1160/?      1161/?      1162/?      1163/?      1164/?      1165/?      1166/?      1167/?      1168/?      1169/?      1170/?      1171/?      1172/?      1173/?      1174/?      1175/?      1176/?      1177/?      1178/?      1179/?      1180/?      1181/?      1182/?      1183/?      1184/?      1185/?      1186/?      1187/?      1188/?      1189/?      1190/?      1191/?      1192/?      1193/?      1194/?      1195/?      1196/?      1197/?      1198/?      1199/?      1200/?      1201/?      1202/?      1203/?      1204/?      1205/?      1206/?      1207/?      1208/?      1209/?      1210/?      1211/?      1212/?      1213/?      1214/?      1215/?      1216/?      1217/?      1218/?      1219/?      1220/?      1221/?      1222/?      1223/?      1224/?      1225/?      1226/?      1227/?      1228/?      1229/?      1230/?      1231/?      1232/?      1233/?      1234/?      1235/?      1236/?      1237/?      1238/?      1239/?      1240/?      1241/?      1242/?      1243/?      1244/?      1245/?      1246/?      1247/?      1248/?      1249/?      1250/?      1251/?      1252/?      1253/?      1254/?      1255/?      1256/?      1257/?      1258/?      1259/?      1260/?      1261/?      1262/?      1263/?      1264/?      1265/?      1266/?      1267/?      1268/?      1269/?      1270/?      1271/?      1272/?      1273/?      1274/?      1275/?      1276/?      1277/?      1278/?      1279/?      1280/?      1281/?      1282/?      1283/?      1284/?      1285/?      1286/?      1287/?      1288/?      1289/?      1290/?      1291/?      1292/?      1293/?      1294/?      1295/?      1296/?      1297/?      1298/?      1299/?      1300/?      1301/?      1302/?      1303/?      1304/?      1305/?      1306/?      1307/?      1308/?      1309/?      1310/?      1311/?      1312/?      1313/?      1314/?      1315/?      1316/?      1317/?      1318/?      1319/?      1320/?      1321/?      1322/?      1323/?      1324/?      1325/?      1326/?      1327/?      1328/?      1329/?      1330/?      1331/?      1332/?      1333/?      1334/?      1335/?      1336/?      1337/?      1338/?      1339/?      1340/?      1341/?      1342/?      1343/?      1344/?      1345/?      1346/?      1347/?      1348/?      1349/?      1350/?      1351/?      1352/?      1353/?      1354/?      1355/?      1356/?      1357/?      1358/?      1359/?      1360/?      1361/?      1362/?      1363/?      1364/?      1365/?      1366/?      1367/?      1368/?      1369/?      1370/?      1371/?      1372/?      1373/?      1374/?      1375/?      1376/?      1377/?      1378/?      1379/?      1380/?      1381/?      1382/?      1383/?      1384/?      1385/?      1386/?      1387/?      1388/?      1389/?      1390/?      1391/?      1392/?      1393/?      1394/?      1395/?      1396/?      1397/?      1398/?      1399/?      1400/?      1401/?      1402/?      1403/?      1404/?      1405/?      1406/?      1407/?      1408/?      1409/?      1410/?      1411/?      1412/?      1413/?      1414/?      1415/?      1416/?      1417/?      1418/?      1419/?      1420/?      1421/?      1422/?      1423/?      1424/?      1425/?      1426/?      1427/?      1428/?      1429/?      1430/?      1431/?      1432/?      1433/?      1434/?      1435/?      1436/?      1437/?      1438/?      1439/?      1440/?      1441/?      1442/?      1443/?      1444/?      1445/?      1446/?      1447/?      1448/?      1449/?      1450/?      1451/?      1452/?      1453/?      1454/?      1455/?      1456/?      1457/?      1458/?      1459/?      1460/?      1461/?      1462/?      1463/?      1464/?      1465/?      1466/?      1467/?      1468/?      1469/?      1470/?      1471/?      1472/?      1473/?      1474/?      1475/?      1476/?      1477/?      1478/?      1479/?      1480/?      1481/?      1482/?      1483/?      1484/?      1485/?      1486/?      1487/?      1488/?      1489/?      1490/?      1491/?      1492/?      1493/?      1494/?      1495/?      1496/?      1497/?      1498/?      1499/?      1500/?      1501/?      1502/?      1503/?      1504/?      1505/?      1506/?      1507/?      1508/?      1509/?      1510/?      1511/?      1512/?      1513/?      1514/?      1515/?      1516/?      1517/?      1518/?      1519/?      1520/?      1521/?      1522/?      1523/?      1524/?      1525/?      1526/?      1527/?      1528/?      1529/?      1530/?      1531/?      1532/?      1533/?      1534/?      1535/?      1536/?      1537/?      1538/?      1539/?      1540/?      1541/?      1542/?      1543/?      1544/?      1545/?      1546/?      1547/?      1548/?      1549/?      1550/?      1551/?      1552/?      1553/?      1554/?      1555/?      1556/?      1557/?      1558/?      1559/?      1560/?      1561/?      1562/?      1563/?      1564/?      1565/?      1566/?      1567/?      1568/?      1569/?      1570/?      1571/?      1572/?      1573/?      1574/?      1575/?      1576/?      1577/?      1578/?      1579/?      1580/?      1581/?      1582/?      1583/?      1584/?      1585/?      1586/?      1587/?      1588/?      1589/?      1590/?      1591/?      1592/?      1593/?      1594/?      1595/?      1596/?      1597/?      1598/?      1599/?      1600/?      1601/?      1602/?      1603/?      1604/?      1605/?      1606/?      1607/?      1608/?      1609/?      1610/?      1611/?      1612/?      1613/?      1614/?      1615/?      1616/?      1617/?      1618/?      1619/?      1620/?      1621/?      1622/?      1623/?      1624/?      1625/?      1626/?      1627/?      1628/?      1629/?      1630/?      1631/?      1632/?      1633/?      1634/?      1635/?      1636/?      1637/?      1638/?      1639/?      1640/?      1641/?      1642/?      1643/?      1644/?      1645/?      1646/?      1647/?      1648/?      1649/?      1650/?      1651/?      1652/?      1653/?      1654/?      1655/?      1656/?      1657/?      1658/?      1659/?      1660/?      1661/?      1662/?      1663/?      1664/?      1665/?      1666/?      1667/?      1668/?      1669/?      1670/?      1671/?      1672/?      1673/?      1674/?      1675/?      1676/?      1677/?      1678/?      1679/?      1680/?      1681/?      1682/?      1683/?      1684/?      1685/?      1686/?      1687/?      1688/?      1689/?      1690/?      1691/?      1692/?      1693/?      1694/?      1695/?      1696/?      1697/?      1698/?      1699/?      1700/?      1701/?      1702/?      1703/?      1704/?      1705/?      1706/?      1707/?      1708/?      1709/?      1710/?      1711/?      1712/?      1713/?      1714/?      1715/?      1716/?      1717/?      1718/?      1719/?      1720/?      1721/?      1722/?      1723/?      1724/?      1725/?      1726/?      1727/?      1728/?      1729/?      1730/?      1731/?      1732/?      1733/?      1734/?      1735/?      1736/?      1737/?      1738/?      1739/?      1740/?      1741/?      1742/?      1743/?      1744/?      1745/?      1746/?      1747/?      1748/?      1749/?      1750/?      1751/?      1752/?      1753/?      1754/?      1755/?      1756/?      1757/?      1758/?      1759/?      1760/?      1761/?      1762/?      1763/?      1764/?      1765/?      1766/?      1767/?      1768/?      1769/?      1770/?      1771/?      1772/?      1773/?      1774/?      1775/?      1776/?      1777/?      1778/?      1779/?      1780/?      1781/?      1782/?      1783/?      1784/?      1785/?      1786/?      1787/?      1788/?      1789/?      1790/?      1791/?      1792/?      1793/?      1794/?      1795/?      1796/?      1797/?      1798/?      1799/?      1800/?      1801/?      1802/?      1803/?      1804/?      1805/?      1806/?      1807/?      1808/?      1809/?      1810/?      1811/?      1812/?      1813/?      1814/?      1815/?      1816/?      1817/?      1818/?      1819/?      1820/?      1821/?      1822/?      1823/?      1824/?      1825/?      1826/?      1827/?      1828/?      1829/?      1830/?      1831/?      1832/?      1833/?      1834/?      1835/?      1836/?      1837/?      1838/?      1839/?      1840/?      1841/?      1842/?      1843/?      1844/?      1845/?      1846/?      1847/?      1848/?      1849/?      1850/?      1851/?      1852/?      1853/?      1854/?      1855/?      1856/?      1857/?      1858/?      1859/?      1860/?      1861/?      1862/?      1863/?      1864/?      1865/?      1866/?      1867/?      1868/?      1869/?      1870/?      1871/?      1872/?      1873/?      1874/?      1875/?      1876/?      1877/?      1878/?      1879/?      1880/?      1881/?      1882/?      1883/?      1884/?      1885/?      1886/?      1887/?      1888/?      1889/?      1890/?      1891/?      1892/?      1893/?      1894/?      1895/?      1896/?      1897/?      1898/?      1899/?      1900/?      1901/?      1902/?      1903/?      1904/?      1905/?      1906/?      1907/?      1908/?      1909/?      1910/?      1911/?      1912/?      1913/?      1914/?      1915/?      1916/?      1917/?      1918/?      1919/?      1920/?      1921/?      1922/?      1923/?      1924/?      1925/?      1926/?      1927/?      1928/?      1929/?      1930/?      1931/?      1932/?      1933/?      1934/?      1935/?      1936/?      1937/?      1938/?      1939/?      1940/?      1941/?      1942/?      1943/?      1944/?      1945/?      1946/?      1947/?      1948/?      1949/?      1950/?      1951/?      1952/?      1953/?      1954/?      1955/?      1956/?      1957/?      1958/?      1959/?      1960/?      1961/?      1962/?      1963/?      1964/?      1965/?      1966/?      1967/?      1968/?      1969/?      1970/?      1971/?      1972/?      1973/?      1974/?      1975/?      1976/?      1977/?      1978/?      1979/?      1980/?      1981/?      1982/?      1983/?      1984/?      1985/?      1986/?      1987/?      1988/?      1989/?      1990/?      1991/?      1992/?      1993/?      1994/?      1995/?      1996/?      1997/?      1998/?      1999/?      2000/?      2001/?      2002/?      2003/?      2004/?      2005/?      2006/?      2007/?      2008/?      2009/?      2010/?      2011/?      2012/?      2013/?      2014/?      2015/?      2016/?      2017/?      2018/?      2019/?      2020/?      2021/?      2022/?      2023/?      2024/?      2025/?      2026/?      2027/?      2028/?      2029/?      2030/?      2031/?      2032/?      2033/?      2034/?      2035/?      2036/?      2037/?      2038/?      2039/?      2040/?      2041/?      2042/?      2043/?      2044/?      2045/?      2046/?      2047/?      2048/?      2049/?      2050/?      2051/?      2052/?      2053/?      2054/?      2055/?      2056/?      2057/?      2058/?      2059/?      2060/?      2061/?      2062/?      2063/?      2064/?      2065/?      2066/?      2067/?      2068/?      2069/?      2070/?      2071/?      2072/?      2073/?      2074/?      2075/?      2076/?      2077/?      2078/?      2079/?      2080/?      2081/?      2082/?      2083/?      2084/?      2085/?      2086/?      2087/?      2088/?      2089/?      2090/?      2091/?      2092/?      2093/?      2094/?      2095/?      2096/?      2097/?      2098/?      2099/?      2100/?      2101/?      2102/?      2103/?      2104/?      2105/?      2106/?      2107/?      2108/?      2109/?      2110/?      2111/?      2112/?      2113/?      2114/?      2115/?      2116/?      2117/?      2118/?      2119/?      2120/?      2121/?      2122/?      2123/?      2124/?      2125/?      2126/?      2127/?      2128/?      2129/?      2130/?      2131/?      2132/?      2133/?      2134/?      2135/?      2136/?      2137/?      2138/?      2139/?      2140/?      2141/?      2142/?      2143/?      2144/?      2145/?      2146/?      2147/?      2148/?      2149/?      2150/?      2151/?      2152/?      2153/?      2154/?      2155/?      2156/?      2157/?      2158/?      2159/?      2160/?      2161/?      2162/?      2163/?      2164/?      2165/?      2166/?      2167/?      2168/?      2169/?      2170/?      2171/?      2172/?      2173/?      2174/?      2175/?      2176/?      2177/?      2178/?      2179/?      2180/?      2181/?      2182/?      2183/?      2184/?      2185/?      2186/?      2187/?      2188/?      2189/?      2190/?      2191/?      2192/?      2193/?      2194/?      2195/?      2196/?      2197/?      2198/?      2199/?      2200/?      2201/?      2202/?      2203/?      2204/?      2205/?      2206/?      2207/?      2208/?      2209/?      2210/?      2211/?      2212/?      2213/?      2214/?      2215/?      2216/?      2217/?      2218/?      2219/?      2220/?      2221/?      2222/?      2223/?      2224/?      2225/?      2226/?      2227/?      2228/?      2229/?      2230/?      2231/?      2232/?      2233/?      2234/?      2235/?      2236/?      2237/?      2238/?      2239/?      2240/?      2241/?      2242/?      2243/?      2244/?      2245/?      2246/?      2247/?      2248/?      2249/?      2250/?      2251/?      2252/?      2253/?      2254/?      2255/?      2256/?      2257/?      2258/?      2259/?      2260/?      2261/?      2262/?      2263/?      2264/?      2265/?      2266/?      2267/?      2268/?      2269/?      2270/?      2271/?      2272/?      2273/?      2274/?      2275/?      2276/?      2277/?      2278/?      2279/?      2280/?      2281/?      2282/?      2283/?      2284/?      2285/?      2286/?      2287/?      2288/?      2289/?      2290/?      2291/?      2292/?      2293/?      2294/?      2295/?      2296/?      2297/?      2298/?      2299/?      2300/?      2301/?      2302/?      2303/?      2304/?      2305/?      2306/?      2307/?      2308/?      2309/?      2310/?      2311/?      2312/?      2313/?      2314/?      2315/?      2316/?      2317/?      2318/?      2319/?      2320/?      2321/?      2322/?      2323/?      2324/?      2325/?      2326/?      2327/?      2328/?      2329/?      2330/?      2331/?      2332/?      2333/?      2334/?      2335/?      2336/?      2337/?      2338/?      2339/?      2340/?      2341/?      2342/?      2343/?      2344/?      2345/?      2346/?      2347/?      2348/?      2349/?      2350/?      2351/?      2352/?      2353/?      2354/?      2355/?      2356/?      2357/?      2358/?      2359/?      2360/?      2361/?      2362/?      2363/?      2364/?      2365/?      2366/?      2367/?      2368/?      2369/?      2370/?      2371/?      2372/?      2373/?      2374/?      2375/?      2376/?      2377/?      2378/?      2379/?      2380/?      2381/?      2382/?      2383/?      2384/?      2385/?      2386/?      2387/?      2388/?      2389/?      2390/?      2391/?      2392/?      2393/?      2394/?      2395/?      2396/?      2397/?      2398/?      2399/?      2400/?      2401/?      2402/?      2403/?      2404/?      2405/?      2406/?      2407/?      2408/?      2409/?      2410/?      2411/?      2412/?      2413/?      2414/?      2415/?      2416/?      2417/?      2418/?      2419/?      2420/?      2421/?      2422/?      2423/?      2424/?      2425/?      2426/?      2427/?      2428/?      2429/?      2430/?      2431/?      2432/?      2433/?      2434/?      2435/?      2436/?      2437/?      2438/?      2439/?      2440/?      2441/?      2442/?      2443/?      2444/?      2445/?      2446/?      2447/?      2448/?      2449/?      2450/?      2451/?      2452/?      2453/?      2454/?      2455/?      2456/?      2457/?      2458/?      2459/?      2460/?      2461/?      2462/?      2463/?      2464/?      2465/?      2466/?      2467/?      2468/?      2469/?      2470/?      2471/?      2472/?      2473/?      2474/?      2475/?      2476/?      2477/?      2478/?      2479/?      2480/?      2481/?      2482/?      2483/?      2484/?      2485/?      2486/?      2487/?      2488/?      2489/?      2490/?      2491/?      2492/?      2493/?      2494/?      2495/?      2496/?      2497/?      2498/?      2499/?      2500/?      2501/?      2502/?      2503/?      2504/?      2505/?      2506/?      2507/?      2508/?      2509/?      2510/?      2511/?      2512/?      2513/?      2514/?      2515/?      2516/?      2517/?      2518/?      2519/?      2520/?      2521/?      2522/?      2523/?      2524/?      2525/?      2526/?      2527/?      2528/?      2529/?      2530/?      2531/?      2532/?      2533/?      2534/?      2535/?      2536/?      2537/?      2538/?      2539/?      2540/?      2541/?      2542/?      2543/?      2544/?      2545/?      2546/?      2547/?      2548/?      2549/?      2550/?      2551/?      2552/?      2553/?      2554/?      2555/?      2556/?      2557/?      2558/?      2559/?      2560/?      2561/?      2562/?      2563/?      2564/?      2565/?      2566/?      2567/?      2568/?      2569/?      2570/?      2571/?      2572/?      2573/?      2574/?      2575/?      2576/?      2577/?      2578/?      2579/?      2580/?      2581/?      2582/?      2583/?      2584/?      2585/?      2586/?      2587/?      2588/?      2589/?      2590/?      2591/?      2592/?      2593/?      2594/?      2595/?      2596/?      2597/?      2598/?      2599/?      2600/?      2601/?      2602/?      2603/?      2604/?      2605/?      2606/?      2607/?      2608/?      2609/?      2610/?      2611/?      2612/?      2613/?      2614/?      2615/?      2616/?      2617/?      2618/?      2619/?      2620/?      2621/?      2622/?      2623/?      2624/?      2625/?      2626/?      2627/?      2628/?      2629/?      2630/?      2631/?      2632/?      2633/?      2634/?      2635/?      2636/?      2637/?      2638/?      2639/?      2640/?      2641/?      2642/?      2643/?      2644/?      2645/?      2646/?      2647/?      2648/?      2649/?      2650/?      2651/?      2652/?      2653/?      2654/?      2655/?      2656/?      2657/?      2658/?      2659/?      2660/?      2661/?      2662/?      2663/?      2664/?      2665/?      2666/?      2667/?      2668/?      2669/?      2670/?      2671/?      2672/?      2673/?      2674/?      2675/?      2676/?      2677/?      2678/?      2679/?      2680/?      2681/?      2682/?      2683/?      2684/?      2685/?      2686/?      2687/?      2688/?      2689/?      2690/?      2691/?      2692/?      2693/?      2694/?      2695/?      2696/?      2697/?      2698/?      2699/?      2700/?      2701/?      2702/?      2703/?      2704/?      2705/?      2706/?      2707/?      2708/?      2709/?      2710/?      2711/?      2712/?      2713/?      2714/?      2715/?      2716/?      2717/?      2718/?      2719/?      2720/?      2721/?      2722/?      2723/?      2724/?      2725/?      2726/?      2727/?      2728/?      2729/?      2730/?      2731/?      2732/?      2733/?      2734/?      2735/?      2736/?      2737/?      2738/?      2739/?      2740/?      2741/?      2742/?      2743/?      2744/?      2745/?      2746/?      2747/?      2748/?      2749/?      2750/?      2751/?      2752/?      2753/?      2754/?      2755/?      2756/?      2757/?      2758/?      2759/?      2760/?      2761/?      2762/?      2763/?      2764/?      2765/?      2766/?      2767/?      2768/?      2769/?      2770/?      2771/?      2772/?      2773/?      2774/?      2775/?      2776/?      2777/?      2778/?      2779/?      2780/?      2781/?      2782/?      2783/?      2784/?      2785/?      2786/?      2787/?      2788/?      2789/?      2790/?      2791/?      2792/?      2793/?      2794/?      2795/?      2796/?      2797/?      2798/?      2799/?      2800/?      2801/?      2802/?      2803/?      2804/?      2805/?      2806/?      2807/?      2808/?      2809/?      2810/?      2811/?      2812/?      2813/?      2814/?      2815/?      2816/?      2817/?      2818/?      2819/?      2820/?      2821/?      2822/?      2823/?      2824/?      2825/?      2826/?      2827/?      2828/?      2829/?      2830/?      2831/?      2832/?      2833/?      2834/?      2835/?      2836/?      2837/?      2838/?      2839/?      2840/?      2841/?      2842/?      2843/?      2844/?      2845/?      2846/?      2847/?      2848/?      2849/?      2850/?      2851/?      2852/?      2853/?      2854/?      2855/?      2856/?      2857/?      2858/?      2859/?      2860/?      2861/?      2862/?      2863/?      2864/?      2865/?      2866/?      2867/?      2868/?      2869/?      2870/?      2871/?      2872/?      2873/?      2874/?      2875/?      2876/?      2877/?      2878/?      2879/?      2880/?      2881/?      2882/?      2883/?      2884/?      2885/?      2886/?      2887/?      2888/?      2889/?      2890/?      2891/?      2892/?      2893/?      2894/?      2895/?      2896/?      2897/?      2898/?      2899/?      2900/?      2901/?      2902/?      2903/?      2904/?      2905/?      2906/?      2907/?      2908/?      2909/?      2910/?      2911/?      2912/?      2913/?      2914/?      2915/?      2916/?      2917/?      2918/?      2919/?      2920/?      2921/?      2922/?      2923/?      2924/?      2925/?      2926/?      2927/?      2928/?      2929/?      2930/?      2931/?      2932/?      2933/?      2934/?      2935/?      2936/?      2937/?      2938/?      2939/?      2940/?      2941/?      2942/?      2943/?      2944/?      2945/?      2946/?      2947/?      2948/?      2949/?      2950/?      2951/?      2952/?      2953/?      2954/?      2955/?      2956/?      2957/?      2958/?      2959/?      2960/?      2961/?      2962/?      2963/?      2964/?      2965/?      2966/?      2967/?      2968/?      2969/?      2970/?      2971/?      2972/?      2973/?      2974/?      2975/?      2976/?      2977/?      2978/?      2979/?      2980/?      2981/?      2982/?      2983/?      2984/?      2985/?      2986/?      2987/?      2988/?      2989/?      2990/?      2991/?      2992/?      2993/?      2994/?      2995/?      2996/?      2997/?      2998/?      2999/?      3000/?      3001/?      3002/?      3003/?      3004/?      3005/?      3006/?      3007/?      3008/?      3009/?      3010/?      3011/?      3012/?      3013/?      3014/?      3015/?      3016/?      3017/?      3018/?      3019/?      3020/?      3021/?      3022/?      3023/?      3024/?      3025/?      3026/?      3027/?      3028/?      3029/?      3030/?      3031/?      3032/?      3033/?      3034/?      3035/?      3036/?      3037/?      3038/?      3039/?      3040/?      3041/?      3042/?      3043/?      3044/?      3045/?      3046/?      3047/?      3048/?      3049/?      3050/?      3051/?      3052/?      3053/?      3054/?      3055/?      3056/?      3057/?      3058/?      3059/?      3060/?      3061/?      3062/?      3063/?      3064/?      3065/?      3066/?      3067/?      3068/?      3069/?      3070/?      3071/?      3072/?      3073/?      3074/?      3075/?      3076/?      3077/?      3078/?      3079/?      3080/?      3081/?      3082/?      3083/?      3084/?      3085/?      3086/?      3087/?      3088/?      3089/?      3090/?      3091/?      3092/?      3093/?      3094/?      3095/?      3096/?      3097/?      3098/?      3099/?      3100/?      3101/?      3102/?      3103/?      3104/?      3105/?      3106/?      3107/?      3108/?      3109/?      3110/?      3111/?      3112/?      3113/?      3114/?      3115/?      3116/?      3117/?      3118/?      3119/?      3120/?      3121/?      3122/?      3123/?      3124/?      3125/?      3126/?      3127/?      3128/?      3129/?      3130/?      3131/?      3132/?      3133/?      3134/?      3135/?      3136/?      3137/?      3138/?      3139/?      3140/?      3141/?      3142/?      3143/?      3144/?      3145/?      3146/?      3147/?      3148/?      3149/?      3150/?      3151/?      3152/?      3153/?      3154/?      3155/?      3156/?      3157/?      3158/?      3159/?      3160/?      3161/?      3162/?      3163/?      3164/?      3165/?      3166/?      3167/?      3168/?      3169/?      3170/?      3171/?      3172/?      3173/?      3174/?      3175/?      3176/?      3177/?      3178/?      3179/?      3180/?      3181/?      3182/?      3183/?      3184/?      3185/?      3186/?      3187/?      3188/?      3189/?      3190/?      3191/?      3192/?      3193/?      3194/?      3195/?      3196/?      3197/?      3198/?      3199/?      3200/?      3201/?      3202/?      3203/?      3204/?      3205/?      3206/?      3207/?      3208/?      3209/?      3210/?      3211/?      3212/?      3213/?      3214/?      3215/?      3216/?      3217/?      3218/?      3219/?      3220/?      3221/?      3222/?      3223/?      3224/?      3225/?      3226/?      3227/?      3228/?      3229/?      3230/?      3231/?      3232/?      3233/?      3234/?      3235/?      3236/?      3237/?      3238/?      3239/?      3240/?      3241/?      3242/?      3243/?      3244/?      3245/?      3246/?      3247/?      3248/?      3249/?      3250/?      3251/?      3252/?      3253/?      3254/?      3255/?      3256/?      3257/?      3258/?      3259/?      3260/?      3261/?      3262/?      3263/?      3264/?      3265/?      3266/?      3267/?      3268/?      3269/?      3270/?      3271/?      3272/?      3273/?      3274/?      3275/?      3276/?      3277/?      3278/?      3279/?      3280/?      3281/?      3282/?      3283/?      3284/?      3285/?      3286/?      3287/?      3288/?      3289/?      3290/?      3291/?      3292/?      3293/?      3294/?      3295/?      3296/?      3297/?      3298/?      3299/?      3300/?      3301/?      3302/?      3303/?      3304/?      3305/?      3306/?      3307/?      3308/?      3309/?      3310/?      3311/?      3312/?      3313/?      3314/?      3315/?      3316/?      3317/?      3318/?      3319/?      3320/?      3321/?      3322/?      3323/?      3324/?      3325/?      3326/?      3327/?      3328/?      3329/?      3330/?      3331/?      3332/?      3333/?      3334/?      3335/?      3336/?      3337/?      3338/?      3339/?      3340/?      3341/?      3342/?      3343/?      3344/?      3345/?      3346/?      3347/?      3348/?      3349/?      3350/?      3351/?      3352/?      3353/?      3354/?      3355/?      3356/?      3357/?      3358/?      3359/?      3360/?      3361/?      3362/?      3363/?      3364/?      3365/?      3366/?      3367/?      3368/?      3369/?      3370/?      3371/?      3372/?      3373/?      3374/?      3375/?      3376/?      3377/?      3378/?      3379/?      3380/?      3381/?      3382/?      3383/?      3384/?      3385/?      3386/?      3387/?      3388/?      3389/?      3390/?      3391/?      3392/?      3393/?      3394/?      3395/?      3396/?      3397/?      3398/?      3399/?      3400/?      3401/?      3402/?      3403/?      3404/?      3405/?      3406/?      3407/?      3408/?      3409/?      3410/?      3411/?      3412/?      3413/?      3414/?      3415/?      3416/?      3417/?      3418/?      3419/?      3420/?      3421/?      3422/?      3423/?      3424/?      3425/?      3426/?      3427/?      3428/?      3429/?      3430/?      3431/?      3432/?      3433/?      3434/?      3435/?      3436/?      3437/?      3438/?      3439/?      3440/?      3441/?      3442/?      3443/?      3444/?      3445/?      3446/?      3447/?      3448/?      3449/?      3450/?      3451/?      3452/?      3453/?      3454/?      3455/?      3456/?      3457/?      3458/?      3459/?      3460/?      3461/?      3462/?      3463/?      3464/?      3465/?      3466/?      3467/?      3468/?      3469/?      3470/?      3471/?      3472/?      3473/?      3474/?      3475/?      3476/?      3477/?      3478/?      3479/?      3480/?      3481/?      3482/?      3483/?      3484/?      3485/?      3486/?      3487/?      3488/?      3489/?      3490/?      3491/?      3492/?      3493/?      3494/?      3495/?      3496/?      3497/?      3498/?      3499/?      3500/?      3501/?      3502/?      3503/?      3504/?      3505/?      3506/?      3507/?      3508/?      3509/?      3510/?      3511/?      3512/?      3513/?      3514/?      3515/?      3516/?      3517/?      3518/?      3519/?      3520/?      3521/?      3522/?      3523/?      3524/?      3525/?      3526/?      3527/?      3528/?      3529/?      3530/?      3531/?      3532/?      3533/?      3534/?      3535/?      3536/?      3537/?      3538/?      3539/?      3540/?      3541/?      3542/?      3543/?      3544/?      3545/?      3546/?      3547/?      3548/?      3549/?      3550/?      3551/?      3552/?      3553/?      3554/?      3555/?      3556/?      3557/?      3558/?      3559/?      3560/?      3561/?      3562/?      3563/?      3564/?      3565/?      3566/?      3567/?      3568/?      3569/?      3570/?      3571/?      3572/?      3573/?      3574/?      3575/?      3576/?      3577/?      3578/?      3579/?      3580/?      3581/?      3582/?      3583/?      3584/?      3585/?      3586/?      3587/?      3588/?      3589/?      3590/?      3591/?      3592/?      3593/?      3594/?      3595/?      3596/?      3597/?      3598/?      3599/?      3600/?      3601/?      3602/?      3603/?      3604/?      3605/?      3606/?      3607/?      3608/?      3609/?      3610/?      3611/?      3612/?      3613/?      3614/?      3615/?      3616/?      3617/?      3618/?      3619/?      3620/?      3621/?      3622/?      3623/?      3624/?      3625/?      3626/?      3627/?      3628/?      3629/?      3630/?      3631/?      3632/?      3633/?      3634/?      3635/?      3636/?      3637/?      3638/?      3639/?      3640/?      3641/?      3642/?      3643/?      3644/?      3645/?      3646/?      3647/?      3648/?      3649/?      3650/?      3651/?      3652/?      3653/?      3654/?      3655/?      3656/?      3657/?      3658/?      3659/?      3660/?      3661/?      3662/?      3663/?      3664/?      3665/?      3666/?      3667/?      3668/?      3669/?      3670/?      3671/?      3672/?      3673/?      3674/?      3675/?      3676/?      3677/?      3678/?      3679/?      3680/?      3681/?      3682/?      3683/?      3684/?      3685/?      3686/?      3687/?      3688/?      3689/?      3690/?      3691/?      3692/?      3693/?      3694/?      3695/?      3696/?      3697/?      3698/?      3699/?      3700/?      3701/?      3702/?      3703/?      3704/?      3705/?      3706/?      3707/?      3708/?      3709/?      3710/?      3711/?      3712/?      3713/?      3714/?      3715/?      3716/?      3717/?      3718/?      3719/?      3720/?      3721/?      3722/?      3723/?      3724/?      3725/?      3726/?      3727/?      3728/?      3729/?      3730/?      3731/?      3732/?      3733/?      3734/?      3735/?      3736/?      3737/?      3738/?      3739/?      3740/?      3741/?      3742/?      3743/?      3744/?      3745/?      3746/?      3747/?      3748/?      3749/?      3750/?      3751/?      3752/?      3753/?      3754/?      3755/?      3756/?      3757/?      3758/?      3759/?      3760/?      3761/?      3762/?      3763/?      3764/?      3765/?      3766/?      3767/?      3768/?      3769/?      3770/?      3771/?      3772/?      3773/?      3774/?      3775/?      3776/?      3777/?      3778/?      3779/?      3780/?      3781/?      3782/?      3783/?      3784/?      3785/?      3786/?      3787/?      3788/?      3789/?      3790/?      3791/?      3792/?      3793/?      3794/?      3795/?      3796/?      3797/?      3798/?      3799/?      3800/?      3801/?      3802/?      3803/?      3804/?      3805/?      3806/?      3807/?      3808/?      3809/?      3810/?      3811/?      3812/?      3813/?      3814/?      3815/?      3816/?      3817/?      3818/?      3819/?      3820/?      3821/?      3822/?      3823/?      3824/?      3825/?      3826/?      3827/?      3828/?      3829/?      3830/?      3831/?      3832/?      3833/?      3834/?      3835/?      3836/?      3837/?      3838/?      3839/?      3840/?      3841/?      3842/?      3843/?      3844/?      3845/?      3846/?      3847/?      3848/?      3849/?      3850/?      3851/?      3852/?      3853/?      3854/?      3855/?      3856/?      3857/?      3858/?      3859/?      3860/?      3861/?      3862/?      3863/?      3864/?      3865/?      3866/?      3867/?      3868/?      3869/?      3870/?      3871/?      3872/?      3873/?      3874/?      3875/?      3876/?      3877/?      3878/?      3879/?      3880/?      3881/?      3882/?      3883/?      3884/?      3885/?      3886/?      3887/?      3888/?      3889/?      3890/?      3891/?      3892/?      3893/?      3894/?      3895/?      3896/?      3897/?      3898/?      3899/?      3900/?      3901/?      3902/?      3903/?      3904/?      3905/?      3906/?      3907/?      3908/?      3909/?      3910/?      3911/?      3912/?      3913/?      3914/?      3915/?      3916/?      3917/?      3918/?      3919/?      3920/?      3921/?      3922/?      3923/?      3924/?      3925/?      3926/?      3927/?      3928/?      3929/?      3930/?      3931/?      3932/?      3933/?      3934/?      3935/?      3936/?      3937/?      3938/?      3939/?      3940/?      3941/?      3942/?      3943/?      3944/?      3945/?      3946/?      3947/?      3948/?      3949/?      3950/?      3951/?      3952/?      3953/?      3954/?      3955/?      3956/?      3957/?      3958/?      3959/?      3960/?      3961/?      3962/?      3963/?      3964/?      3965/?      3966/?      3967/?      3968/?      3969/?      3970/?      3971/?      3972/?      3973/?      3974/?      3975/?      3976/?      3977/?      3978/?      3979/?      3980/?      3981/?      3982/?      3983/?      3984/?      3985/?      3986/?      3987/?      3988/?      3989/?      3990/?      3991/?      3992/?      3993/?      3994/?      3995/?      3996/?      3997/?      3998/?      3999/?      4000/?      4001/?      4002/?      4003/?      4004/?      4005/?      4006/?      4007/?      4008/?      4009/?      4010/?      4011/?      4012/?      4013/?      4014/?      4015/?      4016/?      4017/?      4018/?      4019/?      4020/?      4021/?      4022/?      4023/?      4024/?      4025/?      4026/?      4027/?      4028/?      4029/?      4030/?      4031/?      4032/?      4033/?      4034/?      4035/?      4036/?      4037/?      4038/?      4039/?      4040/?      4041/?      4042/?      4043/?      4044/?      4045/?      4046/?      4047/?      4048/?      4049/?      4050/?      4051/?      4052/?      4053/?      4054/?      4055/?      4056/?      4057/?      4058/?      4059/?      4060/?      4061/?      4062/?      4063/?      4064/?      4065/?      4066/?      4067/?      4068/?      4069/?      4070/?      4071/?      4072/?      4073/?      4074/?      4075/?      4076/?      4077/?      4078/?      4079/?      4080/?      4081/?      4082/?      4083/?      4084/?      4085/?      4086/?      4087/?      4088/?      4089/?      4090/?      4091/?      4092/?      4093/?      4094/?      4095/?      4096/?      4097/?      4098/?      4099/?      4100/?      4101/?      4102/?      4103/?      4104/?      4105/?      4106/?      4107/?      4108/?      4109/?      4110/?      4111/?      4112/?      4113/?      4114/?      4115/?      4116/?      4117/?      4118/?      4119/?      4120/?      4121/?      4122/?      4123/?      4124/?      4125/?      4126/?      4127/?      4128/?      4129/?      4130/?      4131/?      4132/?      4133/?      4134/?      4135/?      4136/?      4137/?      4138/?      4139/?      4140/?      4141/?      4142/?      4143/?      4144/?      4145/?      4146/?      4147/?      4148/?      4149/?      4150/?      4151/?      4152/?      4153/?      4154/?      4155/?      4156/?      4157/?      4158/?      4159/?      4160/?      4161/?      4162/?      4163/?      4164/?      4165/?      4166/?      4167/?      4168/?      4169/?      4170/?      4171/?      4172/?      4173/?      4174/?      4175/?      4176/?      4177/?      4178/?      4179/?      4180/?      4181/?      4182/?      4183/?      4184/?      4185/?      4186/?      4187/?      4188/?      4189/?      4190/?      4191/?      4192/?      4193/?      4194/?      4195/?      4196/?      4197/?      4198/?      4199/?      4200/?      4201/?      4202/?      4203/?      4204/?      4205/?      4206/?      4207/?      4208/?      4209/?      4210/?      4211/?      4212/?      4213/?      4214/?      4215/?      4216/?      4217/?      4218/?      4219/?      4220/?      4221/?      4222/?      4223/?      4224/?      4225/?      4226/?      4227/?      4228/?      4229/?      4230/?      4231/?      4232/?      4233/?      4234/?      4235/?      4236/?      4237/?      4238/?      4239/?      4240/?      4241/?      4242/?      4243/?      4244/?      4245/?      4246/?      4247/?      4248/?      4249/?      4250/?      4251/?      4252/?      4253/?      4254/?      4255/?      4256/?      4257/?      4258/?      4259/?      4260/?      4261/?      4262/?      4263/?      4264/?      4265/?      4266/?      4267/?      4268/?      4269/?      4270/?      4271/?      4272/?      4273/?      4274/?      4275/?      4276/?      4277/?      4278/?      4279/?      4280/?      4281/?      4282/?      4283/?      4284/?      4285/?      4286/?      4287/?      4288/?      4289/?      4290/?      4291/?      4292/?      4293/?      4294/?      4295/?      4296/?      4297/?      4298/?      4299/?      4300/?      4301/?      4302/?      4303/?      4304/?      4305/?      4306/?      4307/?      4308/?      4309/?      4310/?      4311/?      4312/?      4313/?      4314/?      4315/?      4316/?      4317/?      4318/?      4319/?      4320/?      4321/?      4322/?      4323/?      4324/?      4325/?      4326/?      4327/?      4328/?      4329/?      4330/?      4331/?      4332/?      4333/?      4334/?      4335/?      4336/?      4337/?      4338/?      4339/?      4340/?      4341/?      4342/?      4343/?      4344/?      4345/?      4346/?      4347/?      4348/?      4349/?      4350/?      4351/?      4352/?      4353/?      4354/?      4355/?      4356/?      4357/?      4358/?      4359/?      4360/?      4361/?      4362/?      4363/?      4364/?      4365/?      4366/?      4367/?      4368/?      4369/?      4370/?      4371/?      4372/?      4373/?      4374/?      4375/?      4376/?      4377/?      4378/?      4379/?      4380/?      4381/?      4382/?      4383/?      4384/?      4385/?      4386/?      4387/?      4388/?      4389/?      4390/?      4391/?      4392/?      4393/?      4394/?      4395/?      4396/?      4397/?      4398/?      4399/?      4400/?      4401/?      4402/?      4403/?      4404/?      4405/?      4406/?      4407/?      4408/?      4409/?      4410/?      4411/?      4412/?      4413/?      4414/?      4415/?      4416/?      4417/?      4418/?      4419/?      4420/?      4421/?      4422/?      4423/?      4424/?      4425/?      4426/?      4427/?      4428/?      4429/?      4430/?      4431/?      4432/?      4433/?      4434/?      4435/?      4436/?      4437/?      4438/?      4439/?      4440/?      4441/?      4442/?      4443/?      4444/?      4445/?      4446/?      4447/?      4448/?      4449/?      4450/?      4451/?      4452/?      4453/?      4454/?      4455/?      4456/?      4457/?      4458/?      4459/?      4460/?      4461/?      4462/?      4463/?      4464/?      4465/?      4466/?      4467/?      4468/?      4469/?      4470/?      4471/?      4472/?      4473/?      4474/?      4475/?      4476/?      4477/?      4478/?      4479/?      4480/?      4481/?      4482/?      4483/?      4484/?      4485/?      4486/?      4487/?      4488/?      4489/?      4490/?      4491/?      4492/?      4493/?      4494/?      4495/?      4496/?      4497/?      4498/?      4499/?      4500/?      4501/?      4502/?      4503/?      4504/?      4505/?      4506/?      4507/?      4508/?      4509/?      4510/?      4511/?      4512/?      4513/?      4514/?      4515/?      4516/?      4517/?      4518/?      4519/?      4520/?      4521/?      4522/?      4523/?      4524/?      4525/?      4526/?      4527/?      4528/?      4529/?      4530/?      4531/?      4532/?      4533/?      4534/?      4535/?      4536/?      4537/?      4538/?      4539/?      4540/?      4541/?      4542/?      4543/?      4544/?      4545/?      4546/?      4547/?      4548/?      4549/?      4550/?      4551/?      4552/?      4553/?      4554/?      4555/?      4556/?      4557/?      4558/?      4559/?      4560/?      4561/?      4562/?      4563/?      4564/?      4565/?      4566/?      4567/?      4568/?      4569/?      4570/?      4571/?      4572/?      4573/?      4574/?      4575/?      4576/?      4577/?      4578/?      4579/?      4580/?      4581/?      4582/?      4583/?      4584/?      4585/?      4586/?      4587/?      4588/?      4589/?      4590/?      4591/?      4592/?      4593/?      4594/?      4595/?      4596/?      4597/?      4598/?      4599/?      4600/?      4601/?      4602/?      4603/?      4604/?      4605/?      4606/?      4607/?      4608/?      4609/?      4610/?      4611/?      4612/?      4613/?      4614/?      4615/?      4616/?      4617/?      4618/?      4619/?      4620/?      4621/?      4622/?      4623/?      4624/?      4625/?      4626/?      4627/?      4628/?      4629/?      4630/?      4631/?      4632/?      4633/?      4634/?      4635/?      4636/?      FAILED 21, 24, 81, 84, 87, 90, 93, 96, 99, 102, 141, 144, 150, 153, 177, 180, 186, 189, 452, 455, 470, 473, 487, 490, 504, 507, 946, 949, 958, 961, 1091, 1094, 1101, 1104, 1230, 1233, 1249, 1262, 1265, 1276, 1279, 1305, 1315, 1327, 1337, 1500, 1513, 1526, 1529, 1555, 1567, 1580, 1591, 1602, 1605, 1616, 1629, 1640, 1643, 1780, 1793, 1806, 1809, 1835, 1849, 1864, 1877, 1888, 1891, 2036, 2039, 2055, 2070, 2073, 2099, 2113, 2124, 2127, 2138, 2141, 2152, 2155, 2271, 2285, 2299, 2302, 2330, 2340, 2350, 2368, 2505, 2520, 2770, 2773, 2812, 2815, 2850, 2853, 2892, 2895, 3090, 3093, 3132, 3135, 3170, 3173, 3212, 3215, 3508, 3532, 3545, 3591, 3596, 3667, 3672, 3676, 3681, 3685, 3689, 3693, 3698, 3702, 3707, 3711, 3715, 3992, 4008, 4016, 4032, 4038, 4058, 4068, 4088, 4096, 4116, 4126, 4146, 4154, 4176, 4187, 4209, 4310, 4326, 4333, 4349, 4357, 4373, 4380, 4396, 4443, 4446, 4456, 4459, 4470, 4517, 4520, 4530, 4533, 4544
send_multiline1.................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    22/?    23/?    24/?    25/?    ok
serv_connect1...................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    FAILED 5, 12
substitution1...................1/?   2/?   3/?   4/?   5/?   6/?   7/?   8/?   9/?   10/?    11/?    12/?    13/?    14/?    15/?    16/?    17/?    18/?    19/?    20/?    21/?    22/?    23/?    24/?    25/?    26/?    27/?    28/?    29/?    30/?    31/?    32/?    33/?    34/?    35/?    36/?    37/?    38/?    39/?    40/?    41/?    42/?    43/?    44/?    45/?    ok

Failed Set                 Fail/Total (%) Skip Stat  Failing Tests
-------------------------- -------------- ---- ----  ------------------------
msgbuf_unparse1               4/355    1%    0    0  343, 349, 351, 355
send1                       159/4636   3%    0    0  21, 24, 81, 84, 87, ...
serv_connect1                 2/16    12%    0    0  5, 12

Failed 165/7004 tests, 97.64% okay.
Files=13,  Tests=7004,  3.27 seconds (0.42 usr + 1.63 sys = 2.04 CPU)
make[3]: *** [Makefile:934: check-local] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
make[2]: *** [Makefile:757: check-am] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
make[1]: *** [Makefile:475: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source'
make: *** [Makefile:773: check] Error 2
```
