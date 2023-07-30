From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: uboot for riscv64
Date: Sun, 30 Jul 2023 17:03:36 +0000
Message-ID: <246219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246219
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
nix-build -E '(import <nixpkgs>{}).pkgsCross.riscv64.ubootQemuRiscv64Smode'
```
### Build log

Log
```
> nix-build -E '(import <nixpkgs>{}).pkgsCross.riscv64.ubootQemuRiscv64Smode'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
these 4 derivations will be built:
  /nix/store/lqlybd6m0z4an57f1xk5k12ygf79rz4j-unbound-riscv64-unknown-linux-gnu-1.17.1.drv
  /nix/store/mjpyv58ysm90i29x6146d8y3n1b9ldq0-p11-kit-riscv64-unknown-linux-gnu-0.25.0.drv
  /nix/store/3c3lbcc0psmlpkj5ivqil733g738rgkm-gnutls-riscv64-unknown-linux-gnu-3.8.0.drv
  /nix/store/zkvxkiyay47gmx1n3pv2shcyb9259wgv-uboot-qemu-riscv64_smode_defconfig-riscv64-unknown-linux-gnu-2023.01.drv
building '/nix/store/mjpyv58ysm90i29x6146d8y3n1b9ldq0-p11-kit-riscv64-unknown-linux-gnu-0.25.0.drv'...
building '/nix/store/lqlybd6m0z4an57f1xk5k12ygf79rz4j-unbound-riscv64-unknown-linux-gnu-1.17.1.drv'...
unpacking sources
unpacking source archive /nix/store/rxjzj3v62072x4r193q17n5ddza5jp3n-unbound-1.17.1.tar.gz
unpacking sources
unpacking source archive /nix/store/bxyri22nijjmr7lm7872fiwmqgsvlsxj-source
source root is source
patching sources
autoreconfPhase
+ autoreconf --force --install --verbose
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
source root is unbound-1.17.1
setting SOURCE_DATE_EPOCH to timestamp 1673511519 of file unbound-1.17.1/doc/unbound-host.1.in
patching sources
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
autopoint: using AM_GNU_GETTEXT_REQUIRE_VERSION instead of AM_GNU_GETTEXT_VERSION
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
configuring
fixing libtool script ./ltmain.sh
./configure
configure flags: --disable-static --prefix=/nix/store/vfji7daapvvca5fh6hjv2jwl3aszhksf-unbound-riscv64-unknown-linux-gnu-1.17.1 --bindir=/nix/store/vfji7daapvvca5fh6hjv2jwl3aszhksf-unbound-riscv64-unknown-linux-gnu-1.17.1/bin --sbindir=/nix/store/vfji7daapvvca5fh6hjv2jwl3aszhksf-unbound-riscv64-unknown-linux-gnu-1.17.1/sbin --includedir=/nix/store/vfji7daapvvca5fh6hjv2jwl3aszhksf-unbound-riscv64-unknown-linux-gnu-1.17.1/include --oldincludedir=/nix/store/vfji7daapvvca5fh6hjv2jwl3aszhksf-unbound-riscv64-unknown-linux-gnu-1.17.1/include --mandir=/nix/store/c9v9xa2hsj8p9s0c72i5j3ipkncwb17p-unbound-riscv64-unknown-linux-gnu-1.17.1-man/share/man --infodir=/nix/store/vfji7daapvvca5fh6hjv2jwl3aszhksf-unbound-riscv64-unknown-linux-gnu-1.17.1/share/info --docdir=/nix/store/vfji7daapvvca5fh6hjv2jwl3aszhksf-unbound-riscv64-unknown-linux-gnu-1.17.1/share/doc/unbound --libdir=/nix/store/kl6as3bsac9vfgblhqnp9x6kf4bp7hqv-unbound-riscv64-unknown-linux-gnu-1.17.1-lib/lib --libexecdir=/nix/store/kl6as3bsac9vfgblhqnp9x6kf4bp7hqv-unbound-riscv64-unknown-linux-gnu-1.17.1-lib/libexec --localedir=/nix/store/kl6as3bsac9vfgblhqnp9x6kf4bp7hqv-unbound-riscv64-unknown-linux-gnu-1.17.1-lib/share/locale --with-ssl=/nix/store/gqx6k6dbdkankk6wnmdw6ylq6zagll4q-openssl-riscv64-unknown-linux-gnu-3.0.9-dev --with-libexpat=/nix/store/387140c2fixcgm64jpgfymhyv430z4mv-expat-riscv64-unknown-linux-gnu-2.5.0-dev --with-libevent=/nix/store/k4gc78qx1pz9z4fg3d34zswq41nrai8j-libevent-riscv64-unknown-linux-gnu-2.1.12-dev --localstatedir=/var --sysconfdir=/etc --sbindir=\$\{out\}/bin --with-rootkey-file=/nix/store/jv4izpisv1s25m9q4ng2mjd2n2cdfqg9-dns-root-data-riscv64-unknown-linux-gnu-2019-01-11/root.key --enable-pie --enable-relro-now --build=x86_64-unknown-linux-gnu --host=riscv64-unknown-linux-gnu
checking for riscv64-unknown-linux-gnu-gcc... riscv64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether riscv64-unknown-linux-gnu-gcc accepts -g... yes
checking for riscv64-unknown-linux-gnu-gcc option to accept ISO C89... none needed
checking how to run the C preprocessor... riscv64-unknown-linux-gnu-gcc -E
checking for grep that handles long lines and -e... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
Copying file ABOUT-NLS
Copying file build/litter/config.rpath
Copying file build/m4/gettext.m4
checking for memory.h... yes
Copying file build/m4/host-cpu-c-abi.m4
Copying file build/m4/iconv.m4
Copying file build/m4/intlmacosx.m4
Copying file build/m4/lib-ld.m4
checking for strings.h... yes
Copying file build/m4/lib-link.m4
Copying file build/m4/lib-prefix.m4
Copying file build/m4/nls.m4
Copying file build/m4/po.m4
checking for inttypes.h... yes
Copying file build/m4/progtest.m4
Copying file po/Makefile.in.in
Copying file po/Makevars.template
Copying file po/Rules-quot
Copying file po/en@boldquot.header
checking for stdint.h... yes
Copying file po/en@quot.header
Copying file po/insert-header.sin
Copying file po/remove-potcdate.sin
checking for unistd.h... yes
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for an ANSI C-conforming const... yes
checking whether riscv64-unknown-linux-gnu-gcc supports -g... yes
checking whether riscv64-unknown-linux-gnu-gcc supports -O2... yes
checking for riscv64-unknown-linux-gnu-gcc... (cached) riscv64-unknown-linux-gnu-gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether riscv64-unknown-linux-gnu-gcc accepts -g... (cached) yes
checking for riscv64-unknown-linux-gnu-gcc option to accept ISO C89... (cached) none needed
checking riscv64-unknown-linux-gnu-gcc dependency flag... -MM
checking whether riscv64-unknown-linux-gnu-gcc supports -Werror... yes
checking whether riscv64-unknown-linux-gnu-gcc supports -Wall... yes
checking whether riscv64-unknown-linux-gnu-gcc supports -std=c99... yes
checking whether riscv64-unknown-linux-gnu-gcc supports -xc99... no
checking for getopt.h... yes
checking for time.h... yes
checking whether we need -std=c99 -D__EXTENSIONS__ -D_BSD_SOURCE -D_DEFAULT_SOURCE -D_POSIX_C_SOURCE=200112 -D_XOPEN_SOURCE=600 -D_XOPEN_SOURCE_EXTENDED=1 -D_ALL_SOURCE as a flag for riscv64-unknown-linux-gnu-gcc... failed
checking whether we need -std=c99 -D__EXTENSIONS__ -D_BSD_SOURCE -D_DEFAULT_SOURCE -D_POSIX_C_SOURCE=200112 -D_XOPEN_SOURCE=600 -D_ALL_SOURCE as a flag for riscv64-unknown-linux-gnu-gcc... failed
checking whether we need -std=c99 as a flag for riscv64-unknown-linux-gnu-gcc... no
checking whether we need -D_BSD_SOURCE -D_DEFAULT_SOURCE as a flag for riscv64-unknown-linux-gnu-gcc... no
checking whether we need -D_GNU_SOURCE as a flag for riscv64-unknown-linux-gnu-gcc... yes
checking whether we need -D_GNU_SOURCE -D_FRSRESGID as a flag for riscv64-unknown-linux-gnu-gcc... no
checking whether we need -D_POSIX_C_SOURCE=200112 as a flag for riscv64-unknown-linux-gnu-gcc... no
checking whether we need -D__EXTENSIONS__ as a flag for riscv64-unknown-linux-gnu-gcc... failed
checking if riscv64-unknown-linux-gnu-gcc supports -flto... yes
checking if riscv64-unknown-linux-gnu-gcc supports PIE... yes
checking if riscv64-unknown-linux-gnu-gcc supports -Wl,-z,relro,-z,now... yes
checking for inline... inline
checking whether the C compiler (riscv64-unknown-linux-gnu-gcc) accepts the "format" attribute... yes
checking whether the C compiler (riscv64-unknown-linux-gnu-gcc) accepts the "unused" attribute... yes
checking whether the C compiler (riscv64-unknown-linux-gnu-gcc) accepts the "weak" attribute... yes
checking whether the C compiler (riscv64-unknown-linux-gnu-gcc) accepts the "noreturn" attribute... yes
checking for flex... no
checking for lex... no
checking for bison... no
checking for byacc... no
checking for doxygen... no
checking for riscv64-unknown-linux-gnu-strip... riscv64-unknown-linux-gnu-strip
checking build system type... x86_64-unknown-linux-gnu
checking host system type... riscv64-unknown-linux-gnu
checking for riscv64-unknown-linux-gnu-ar... /nix/store/0svpcpzqvcwpp9s3q0sgq5cdjnb39f4n-riscv64-unknown-linux-gnu-stage-final-gcc-wrapper-12.3.0/bin/riscv64-unknown-linux-gnu-ar
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/f9w6388r6q94kd2d8mad6lk7f84a6frq-gnused-4.9/bin/sed
checking for fgrep... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep -F
checking for ld used by riscv64-unknown-linux-gnu-gcc... riscv64-unknown-linux-gnu-ld
checking if the linker (riscv64-unknown-linux-gnu-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... riscv64-unknown-linux-gnu-nm
checking the name lister (riscv64-unknown-linux-gnu-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-unknown-linux-gnu file names to riscv64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for riscv64-unknown-linux-gnu-ld option to reload object files... -r
checking for riscv64-unknown-linux-gnu-objdump... riscv64-unknown-linux-gnu-objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for riscv64-unknown-linux-gnu-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for riscv64-unknown-linux-gnu-ar... /nix/store/0svpcpzqvcwpp9s3q0sgq5cdjnb39f4n-riscv64-unknown-linux-gnu-stage-final-gcc-wrapper-12.3.0/bin/riscv64-unknown-linux-gnu-ar
checking for archiver @FILE support... @
checking for riscv64-unknown-linux-gnu-strip... (cached) riscv64-unknown-linux-gnu-strip
checking for riscv64-unknown-linux-gnu-ranlib... riscv64-unknown-linux-gnu-ranlib
checking for gawk... gawk
checking command to parse riscv64-unknown-linux-gnu-nm output from riscv64-unknown-linux-gnu-gcc object... failed
checking for sysroot... no
checking for a working dd... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/dd
checking how to truncate binary pipes... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/dd bs=4096 count=1
checking for riscv64-unknown-linux-gnu-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
autoreconf: running: aclocal --force -I build/m4
checking if riscv64-unknown-linux-gnu-gcc supports -fno-rtti -fno-exceptions... no
checking for riscv64-unknown-linux-gnu-gcc option to produce PIC... -fPIC -DPIC
checking if riscv64-unknown-linux-gnu-gcc PIC flag -fPIC -DPIC works... yes
checking if riscv64-unknown-linux-gnu-gcc static flag -static works... no
checking if riscv64-unknown-linux-gnu-gcc supports -c -o file.o... yes
checking if riscv64-unknown-linux-gnu-gcc supports -c -o file.o... (cached) yes
checking whether the riscv64-unknown-linux-gnu-gcc linker (riscv64-unknown-linux-gnu-ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for stdarg.h... yes
checking for stdbool.h... yes
checking for netinet/in.h... yes
checking for netinet/tcp.h... yes
checking for sys/param.h... yes
checking for sys/select.h... yes
checking for sys/socket.h... yes
checking for sys/un.h... yes
checking for sys/uio.h... yes
checking for sys/resource.h... yes
checking for arpa/inet.h... yes
checking for syslog.h... yes
checking for netdb.h... yes
autoreconf: configure.ac: tracing
checking for sys/wait.h... yes
checking for pwd.h... yes
checking for glob.h... yes
checking for grp.h... yes
checking for login_cap.h... no
checking for winsock2.h... no
checking for ws2tcpip.h... no
autoreconf: running: libtoolize --copy --force
checking for endian.h... yes
checking for sys/endian.h... no
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build/litter'.
libtoolize: copying file 'build/litter/ltmain.sh'
checking for libkern/OSByteOrder.h... no
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'build/m4'.
libtoolize: copying file 'build/m4/libtool.m4'
checking for sys/ipc.h... yes
libtoolize: copying file 'build/m4/ltoptions.m4'
libtoolize: copying file 'build/m4/ltsugar.m4'
checking for sys/shm.h... yes
libtoolize: copying file 'build/m4/ltversion.m4'
checking for ifaddrs.h... yes
libtoolize: copying file 'build/m4/lt~obsolete.m4'
checking for poll.h... yes
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I build/m4
checking for net/if.h... yes
checking for TargetConditionals.h... no
checking for netioapi.h... no
checking for int8_t... yes
checking for int16_t... yes
checking for int32_t... yes
checking for int64_t... yes
checking for uint8_t... yes
checking for uint16_t... yes
checking for uint32_t... yes
checking for uint64_t... yes
checking for size_t... yes
autoreconf: running: /nix/store/2r4sirr9r8pwh3gspxzjskyb7611qfzm-autoconf-2.71/bin/autoconf --force
checking for ssize_t... yes
checking for uid_t in sys/types.h... yes
checking for pid_t... yes
checking for off_t... yes
configure.ac:519: warning: The macro `AC_HELP_STRING' is obsolete.
configure.ac:519: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:519: the top level
checking for u_char... yes
checking for rlim_t... yes
autoreconf: running: /nix/store/2r4sirr9r8pwh3gspxzjskyb7611qfzm-autoconf-2.71/bin/autoheader --force
checking for socklen_t... yes
checking for in_addr_t... yes
checking for in_port_t... yes
checking if memcmp compares unsigned... cross-compile no
autoreconf: running: automake --add-missing --copy --force-missing
checking size of time_t... 8
configure.ac:39: installing 'build/litter/compile'
configure.ac:42: installing 'build/litter/config.guess'
configure.ac:42: installing 'build/litter/config.sub'
configure.ac:31: installing 'build/litter/install-sh'
configure.ac:31: installing 'build/litter/missing'
configure.ac:30: installing 'build/litter/tap-driver.sh'
Makefile.am: installing 'build/litter/depcomp'
parallel-tests: installing 'build/litter/test-driver'
checking size of size_t... 8
autoreconf: Leaving directory '.'
+ test x1 '=' x
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build/litter/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build/litter/config.guess
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build/litter/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build/litter/config.guess
configuring
fixing libtool script ./build/litter/ltmain.sh
checking for library containing inet_pton... none required
./configure
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/mvnpihh9fzb8p1cixbfhkdri8ap72mq1-p11-kit-riscv64-unknown-linux-gnu-0.25.0 --bindir=/nix/store/26av1ibzgay140v93fisigxziybh3m5w-p11-kit-riscv64-unknown-linux-gnu-0.25.0-bin/bin --sbindir=/nix/store/26av1ibzgay140v93fisigxziybh3m5w-p11-kit-riscv64-unknown-linux-gnu-0.25.0-bin/sbin --includedir=/nix/store/70pfprpy8an73zfbj59fifm7380nhyi1-p11-kit-riscv64-unknown-linux-gnu-0.25.0-dev/include --oldincludedir=/nix/store/70pfprpy8an73zfbj59fifm7380nhyi1-p11-kit-riscv64-unknown-linux-gnu-0.25.0-dev/include --mandir=/nix/store/26av1ibzgay140v93fisigxziybh3m5w-p11-kit-riscv64-unknown-linux-gnu-0.25.0-bin/share/man --infodir=/nix/store/26av1ibzgay140v93fisigxziybh3m5w-p11-kit-riscv64-unknown-linux-gnu-0.25.0-bin/share/info --docdir=/nix/store/mvnpihh9fzb8p1cixbfhkdri8ap72mq1-p11-kit-riscv64-unknown-linux-gnu-0.25.0/share/doc/p11-kit --libdir=/nix/store/mvnpihh9fzb8p1cixbfhkdri8ap72mq1-p11-kit-riscv64-unknown-linux-gnu-0.25.0/lib --libexecdir=/nix/store/mvnpihh9fzb8p1cixbfhkdri8ap72mq1-p11-kit-riscv64-unknown-linux-gnu-0.25.0/libexec --localedir=/nix/store/mvnpihh9fzb8p1cixbfhkdri8ap72mq1-p11-kit-riscv64-unknown-linux-gnu-0.25.0/share/locale --enable-doc --sysconfdir=/etc --localstatedir=/var --with-trust-paths=/etc/ssl/trust-source:/etc/ssl/certs/ca-certificates.crt:/etc/pki/tls/certs/ca-bundle.crt:/var/lib/ca-certificates/ca-bundle.pem:/etc/ssl/cert.pem --build=x86_64-unknown-linux-gnu --host=riscv64-unknown-linux-gnu
checking for library containing socket... none required
checking for unistd.h... (cached) yes
checking for working chown... no
checking vfork.h usability... no
checking for a BSD-compatible install... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/install -c
checking whether build environment is sane... yes
checking for riscv64-unknown-linux-gnu-strip... riscv64-unknown-linux-gnu-strip
checking for a race-free mkdir -p... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/mkdir -p
checking for gawk... gawk
checking vfork.h presence... no
checking for vfork.h... no
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether build environment is sane... yes
checking whether to enable maintainer-specific portions of Makefiles... yes
checking whether make supports nested variables... (cached) yes
checking whether make supports the include directive... yes (GNU style)
checking for riscv64-unknown-linux-gnu-gcc... riscv64-unknown-linux-gnu-gcc
checking for fork... yes
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for vfork... yes
checking for working fork... cross
configure: WARNING: result yes guessed because of cross compilation
checking for working vfork... (cached) yes
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether riscv64-unknown-linux-gnu-gcc accepts -g... yes
checking for _LARGEFILE_SOURCE value needed for large files... no
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for riscv64-unknown-linux-gnu-gcc option to enable C11 features... none needed
checking whether we need -D_LARGEFILE_SOURCE=1 as a flag for riscv64-unknown-linux-gnu-gcc... no
checking if nonblocking sockets work... crosscompile(yes)
checking whether riscv64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking dependency style of riscv64-unknown-linux-gnu-gcc... none
checking whether mkdir has one arg... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for strptime... yes
checking whether strptime works... maybe
checking for GNU libc compatible malloc... no (crosscompile)
checking for inttypes.h... yes
checking if compiler needs -Werror to reject unknown flags... no
checking for stdint.h... yes
checking for the pthreads library -lpthreads... no
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking whether pthreads work without any flags... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for PTHREAD_PRIO_INHERIT... yes
checking whether _XOPEN_SOURCE should be defined... no
checking build system type... x86_64-unknown-linux-gnu
checking host system type... riscv64-unknown-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/f9w6388r6q94kd2d8mad6lk7f84a6frq-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep -F
checking for pthread_spinlock_t... yes
checking for ld used by riscv64-unknown-linux-gnu-gcc... riscv64-unknown-linux-gnu-ld
checking if the linker (riscv64-unknown-linux-gnu-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... riscv64-unknown-linux-gnu-nm
checking the name lister (riscv64-unknown-linux-gnu-nm) interface... BSD nm
checking whether ln -s works... yes
checking for pthread_rwlock_t... yes
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-unknown-linux-gnu file names to riscv64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for riscv64-unknown-linux-gnu-ld option to reload object files... -r
checking for riscv64-unknown-linux-gnu-file... no
checking for file... file
configure: WARNING: using cross tools not prefixed with host triplet
checking for riscv64-unknown-linux-gnu-objdump... riscv64-unknown-linux-gnu-objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for riscv64-unknown-linux-gnu-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for riscv64-unknown-linux-gnu-ar... riscv64-unknown-linux-gnu-ar
checking for archiver @FILE support... @
checking for riscv64-unknown-linux-gnu-strip... (cached) riscv64-unknown-linux-gnu-strip
checking for riscv64-unknown-linux-gnu-ranlib... riscv64-unknown-linux-gnu-ranlib
checking command to parse riscv64-unknown-linux-gnu-nm output from riscv64-unknown-linux-gnu-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/dd
checking how to truncate binary pipes... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/dd bs=4096 count=1
checking for riscv64-unknown-linux-gnu-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if riscv64-unknown-linux-gnu-gcc supports -fno-rtti -fno-exceptions... no
checking for riscv64-unknown-linux-gnu-gcc option to produce PIC... -fPIC -DPIC
checking if riscv64-unknown-linux-gnu-gcc PIC flag -fPIC -DPIC works... yes
checking if riscv64-unknown-linux-gnu-gcc static flag -static works... no
checking if riscv64-unknown-linux-gnu-gcc supports -c -o file.o... yes
checking if riscv64-unknown-linux-gnu-gcc supports -c -o file.o... (cached) yes
checking whether the riscv64-unknown-linux-gnu-gcc linker (riscv64-unknown-linux-gnu-ld) supports shared libraries... yes
checking size of unsigned long... 8
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for shl_load... no
checking for shl_load in -ldld... no
checking for dlopen... yes
checking whether a program can dlopen itself... cross
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking if LD -Wl,--version-script works... yes
checking whether linker understands -z nodelete... yes
checking for riscv64-unknown-linux-gnu-gcc... (cached) riscv64-unknown-linux-gnu-gcc
checking size of pthread_t... 8
checking for SSL... found in /nix/store/gqx6k6dbdkankk6wnmdw6ylq6zagll4q-openssl-riscv64-unknown-linux-gnu-3.0.9-dev
checking whether the compiler supports GNU C... (cached) yes
checking whether riscv64-unknown-linux-gnu-gcc accepts -g... (cached) yes
checking for riscv64-unknown-linux-gnu-gcc option to enable C11 features... (cached) none needed
checking whether riscv64-unknown-linux-gnu-gcc understands -c and -o together... (cached) yes
checking dependency style of riscv64-unknown-linux-gnu-gcc... (cached) none
checking how to run the C preprocessor... riscv64-unknown-linux-gnu-gcc -E
checking pkg-config is at least version 0.9.0... yes
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/bin/msgfmt
checking for gmsgfmt... /nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/bin/msgfmt
checking for xgettext... /nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/bin/xgettext
checking for EVP_sha256 in -lcrypto... yes
checking for msgmerge... /nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/bin/msgmerge
checking for ld... riscv64-unknown-linux-gnu-ld
checking if the linker (riscv64-unknown-linux-gnu-ld) is GNU ld... yes
checking for shared library run path origin... done
checking 32-bit host C ABI... no
checking for ELF binary format... yes
checking for the common suffixes of directories in the library search path... lib,lib,lib
checking for CFPreferencesCopyAppValue... no
checking for openssl/ssl.h... yes
checking for CFLocaleCopyPreferredLanguages... no
checking for openssl/err.h... yes
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking for win32... no
checking for openssl/rand.h... yes
checking whether byte ordering is bigendian... no
checking if libssl needs libdl... no
checking for _Bool... yes
checking for stdbool.h that conforms to C99... yes
checking if libssl needs -lcrypt32... no
checking for LibreSSL... no
checking for openssl/conf.h... yes
checking for openssl/engine.h... yes
checking for openssl/bn.h... yes
checking for openssl/dh.h... yes
checking size of unsigned long... 8
checking for openssl/dsa.h... yes
checking for pthread_create... yes
checking for openssl/rsa.h... yes
checking for nanosleep... yes
checking for openssl/core_names.h... yes
checking for library containing dlopen... none required
checking for library containing gethostbyname... none required
checking for openssl/param_build.h... yes
checking for library containing connect... none required
checking for locale.h... yes
checking for OPENSSL_config... yes
checking for locale_t... yes
checking for newlocale... yes
checking for EVP_sha1... yes
checking for strerror_l... yes
checking for sys/resource.h... yes
checking for EVP_sha256... yes
checking for sys/un.h... yes
checking for ucred.h... no
checking for struct dirent.d_type... yes
checking for EVP_sha512... yes
checking for getprogname... no
checking for getexecname... no
checking for FIPS_mode... no
checking for basename... yes
checking for mkstemp... yes
checking for EVP_default_properties_is_fips_enabled... yes
checking for mkdtemp... yes
checking for getauxval... yes
checking for EVP_MD_CTX_new... yes
checking for getresuid... yes
checking for secure_getenv... yes
checking for OpenSSL_add_all_digests... no
checking for strnstr... no
checking for OPENSSL_init_crypto... yes
checking for memdup... no
checking for strndup... yes
checking for EVP_cleanup... no
checking for reallocarray... yes
checking for riscv64-unknown-linux-gnu-gcc options needed to detect all undeclared functions... none needed
checking whether reallocarray is declared... yes
checking for ENGINE_cleanup... no
checking for fdwalk... no
checking for setenv... yes
checking for ERR_load_crypto_strings... no
checking for getpeereid... no
checking for getpeerucred... no
checking for CRYPTO_cleanup_all_ex_data... no
checking for issetugid... no
checking for isatty... yes
checking for ERR_free_strings... no
checking for strerror_r... yes
configure: error: in `/build/source':
configure: error: cannot run test program while cross compiling
See `config.log' for more details
error: builder for '/nix/store/mjpyv58ysm90i29x6146d8y3n1b9ldq0-p11-kit-riscv64-unknown-linux-gnu-0.25.0.drv' failed with exit code 1;
       last 10 log lines:
       > checking for fdwalk... no
       > checking for setenv... yes
       > checking for getpeereid... no
       > checking for getpeerucred... no
       > checking for issetugid... no
       > checking for isatty... yes
       > checking for strerror_r... yes
       > configure: error: in `/build/source':
       > configure: error: cannot run test program while cross compiling
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/mjpyv58ysm90i29x6146d8y3n1b9ldq0-p11-kit-riscv64-unknown-linux-gnu-0.25.0.drv'.
warning: killing stray builder process 884007 ()...
warning: killing stray builder process 884110 ()...
error: 1 dependencies of derivation '/nix/store/3c3lbcc0psmlpkj5ivqil733g738rgkm-gnutls-riscv64-unknown-linux-gnu-3.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zkvxkiyay47gmx1n3pv2shcyb9259wgv-uboot-qemu-riscv64_smode_defconfig-riscv64-unknown-linux-gnu-2023.01.drv' failed to build
```
### Additional context

### Notify maintainers

### Metadata
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.4, NixOS, 23.11 (Tapir), 23.11.20230721.9ca7856`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246219
