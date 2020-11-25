From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: 2.13.0 -> 2.14.1
Date: Wed, 25 Nov 2020 22:41:03 +0000
Message-ID: <102318.c733977110@nixpkgs.nixlore.dev>
In-Reply-To: <102318@nixpkgs.nixlore.dev>
References: <102318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102318#issuecomment-733977110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102318` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pidgin
- purple-matrix

  1 package built:

- libgnt
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/smznki73b9lj4nvi0n11ckbb9rgwz2cf-pidgin-2.14.1.tar.bz2
source root is pidgin-2.14.1
setting SOURCE_DATE_EPOCH to timestamp 1591867169 of file pidgin-2.14.1/pidgin.spec
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/gdb9qrw2ll3cc0szrm90g7fhkqpjmhva-pidgin-makefile.patch
patching file pidgin/Makefile.am
Hunk #1 succeeded at 153 with fuzz 2 (offset 2 lines).
Hunk #2 succeeded at 176 with fuzz 1 (offset 4 lines).
patching file pidgin/Makefile.in
Hunk #1 succeeded at 745 with fuzz 2 (offset 42 lines).
Hunk #2 succeeded at 768 with fuzz 1 (offset 44 lines).
patching file pidgin/plugins/Makefile.am
Hunk #1 succeeded at 147 (offset 2 lines).
patching file pidgin/plugins/Makefile.in
Hunk #1 succeeded at 813 (offset 32 lines).
applying patch /nix/store/w6k1f18gp041bwvhcsnzsg53b0yanxb3-add-search-path.patch
patching file libpurple/plugin.c
Hunk #1 succeeded at 1178 (offset -3 lines).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/jjms71has1i8vfmxbyhmn6knmcaia0z9-pidgin-2.14.1 --with-nspr-includes=/nix/store/q661k94kbq865nrvwail0ql66wjx66l3-nspr-4.29-dev/include/nspr --with-nspr-libs=/nix/store/papsknpb20qmb8w3970fbbqiihjdfn8i-nspr-4.29/lib --with-nss-includes=/nix/store/vlq7jbksx01byllxni7ygjz65gydrk3s-nss-3.59-dev/include/nss --with-nss-libs=/nix/store/dccbkkacvl789ah9mfc8kwxzg61wmm7z-nss-3.59/lib --with-ncurses-headers=/nix/store/dg9nlkkwlk6n6d0j2n4g116164yl8syx-ncurses-6.2-dev/include --disable-meanwhile --disable-nm --disable-tcl --enable-cyrus-sasl=yes --disable-gtkspell --disable-vv
checking build system type... x86_64-apple-darwin19.6.0
checking host system type... x86_64-apple-darwin19.6.0
checking for a BSD-compatible install... /nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking for sed... /nix/store/8h9dbc09qhr3s760qll6p6011jw5k8gb-gnused-4.8/bin/sed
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
checking whether make supports the include directive... yes (GNU style)
checking dependency style of clang... none
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/8h9dbc09qhr3s760qll6p6011jw5k8gb-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/m2b4kl67rbj0yazivr09iyxmykpp2q0z-gnugrep-3.5/bin/grep
checking for egrep... /nix/store/m2b4kl67rbj0yazivr09iyxmykpp2q0z-gnugrep-3.5/bin/grep -E
checking for fgrep... /nix/store/m2b4kl67rbj0yazivr09iyxmykpp2q0z-gnugrep-3.5/bin/grep -F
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
checking for a working dd... /nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin/dd
checking how to truncate binary pipes... /nix/store/66swkp2v4ign5d7ygs32wld4jwwpyknj-coreutils-8.32/bin/dd bs=4096 count=1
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
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin19.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for pkg-config... /nix/store/vbvyd0w38478l4m281bjbdszg12w1pgd-pkg-config-wrapper-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for size_t... yes
checking for working alloca.h... yes
checking for alloca... yes
checking whether __SUNPRO_C is declared... no
checking for ANSI C header files... (cached) yes
checking for sys/wait.h that is POSIX.1 compatible... yes
checking arpa/nameser_compat.h usability... yes
checking arpa/nameser_compat.h presence... yes
checking for arpa/nameser_compat.h... yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking sys/time.h usability... yes
checking sys/time.h presence... yes
checking for sys/time.h... yes
checking for unistd.h... (cached) yes
checking locale.h usability... yes
checking locale.h presence... yes
checking for locale.h... yes
checking signal.h usability... yes
checking signal.h presence... yes
checking for signal.h... yes
checking for stdint.h... (cached) yes
checking regex.h usability... yes
checking regex.h presence... yes
checking for regex.h... yes
checking for an ANSI C-conforming const... yes
checking whether struct tm is in sys/time.h or time.h... time.h
checking size of time_t... 8
checking whether byte ordering is bigendian... no
checking return type of signal handlers... void
checking for strftime... yes
checking for strdup... yes
checking for strstr... yes
checking for atexit... yes
checking for setlocale... yes
checking for getopt_long... yes
checking for inet_aton... yes
checking for __res_query in -lresolv... no
checking for gethostent in -lnsl... no
checking for socket... yes
checking for getaddrinfo... yes
checking for inet_ntop... yes
checking for getifaddrs... yes
checking for socklen_t... yes
checking for struct sockaddr.sa_len... yes
checking whether IPV6_V6ONLY is declared... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for dlopen... yes
checking for library containing ceil... none required
checking for fileno()... yes
checking for the %z format string in strftime()... yes
checking for res_query in -lresolv... yes
checking CoreFoundation/CoreFoundation.h usability... yes
checking CoreFoundation/CoreFoundation.h presence... yes
checking for CoreFoundation/CoreFoundation.h... yes
checking IOKit/IOKitLib.h usability... yes
checking IOKit/IOKitLib.h presence... yes
checking for IOKit/IOKitLib.h... yes
checking for fink... not found
checking whether NLS is requested... yes
checking for intltool-update... /nix/store/ariclzc7yl3qmbg49i8vqp3448cp77gv-intltool-0.51.0/bin/intltool-update
checking for intltool-merge... /nix/store/ariclzc7yl3qmbg49i8vqp3448cp77gv-intltool-0.51.0/bin/intltool-merge
checking for intltool-extract... /nix/store/ariclzc7yl3qmbg49i8vqp3448cp77gv-intltool-0.51.0/bin/intltool-extract
checking for xgettext... /nix/store/pxrfkfhicynmisr8dxsqhkq44nvm353l-gettext-0.21/bin/xgettext
checking for msgmerge... /nix/store/pxrfkfhicynmisr8dxsqhkq44nvm353l-gettext-0.21/bin/msgmerge
checking for msgfmt... /nix/store/pxrfkfhicynmisr8dxsqhkq44nvm353l-gettext-0.21/bin/msgfmt
checking for gmsgfmt... /nix/store/pxrfkfhicynmisr8dxsqhkq44nvm353l-gettext-0.21/bin/msgfmt
checking for perl... /nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl
checking for perl >= 5.8.1... 5.32.0
checking for XML::Parser... ok
checking for locale.h... (cached) yes
checking for LC_MESSAGES... yes
checking for CFPreferencesCopyAppValue... yes
checking for CFLocaleCopyCurrent... yes
checking libintl.h usability... yes
checking libintl.h presence... yes
checking for libintl.h... yes
checking for ngettext in libc... yes
checking for dgettext in libc... yes
checking for bind_textdomain_codeset... yes
checking for msgfmt... (cached) /nix/store/pxrfkfhicynmisr8dxsqhkq44nvm353l-gettext-0.21/bin/msgfmt
checking for dcgettext... yes
checking if msgfmt accepts -c... yes
checking for gmsgfmt... (cached) /nix/store/pxrfkfhicynmisr8dxsqhkq44nvm353l-gettext-0.21/bin/msgfmt
checking for xgettext... (cached) /nix/store/pxrfkfhicynmisr8dxsqhkq44nvm353l-gettext-0.21/bin/xgettext
checking for catalogs to be installed...  af am ar ar_SA as ast az be@latin bg bn_IN bn br brx bs ca ca@valencia cs da de dz el en_AU en_CA en_GB eo es_AR es et eu fa fi fr ga gl gu he hi hr hu id it ja ka kk km kn ko ks ku_IQ ku lt lv mai mhr mk ml mn mr ms_MY my_MM nb ne nl nn oc or pa pl ps pt_BR pt ro ru sd si sk sl sq sr@latin sr sv sw ta te th tr tt uk ur uz vi xh zh_CN zh_HK zh_TW
checking for glib-2.0 >= 2.16.0 gobject-2.0 gmodule-2.0 gthread-2.0... yes
checking for gio-unix-2.0 >= 2.26... yes
checking for X... libraries , headers 
checking for gethostbyname... yes
checking for connect... yes
checking for remove... yes
checking for shmat... yes
checking for IceConnectionNumber in -lICE... yes
checking for gtk+-2.0 >= 2.10.0... yes
checking for pango >= 1.4.0... yes
checking for x11... yes
checking for XScreenSaverRegister in -lXext... no
checking for XScreenSaverRegister in -lXss... yes
checking for SmcSaveYourselfDone in -lSM... yes
checking X11/SM/SMlib.h usability... yes
checking X11/SM/SMlib.h presence... yes
checking for X11/SM/SMlib.h... yes
checking for gnt >= 2.14.0... yes
checking for initscr in -lncursesw... yes
checking for update_panels in -lpanelw... yes
checking /nix/store/dg9nlkkwlk6n6d0j2n4g116164yl8syx-ncurses-6.2-dev/include/ncurses.h usability... yes
checking /nix/store/dg9nlkkwlk6n6d0j2n4g116164yl8syx-ncurses-6.2-dev/include/ncurses.h presence... yes
checking for /nix/store/dg9nlkkwlk6n6d0j2n4g116164yl8syx-ncurses-6.2-dev/include/ncurses.h... yes
checking if /nix/store/dg9nlkkwlk6n6d0j2n4g116164yl8syx-ncurses-6.2-dev/include/ncurses.h supports wide characters... yes
checking for libxml-2.0 >= 2.6.0... yes
checking for gconftool-2... no
./configure: line 18591: gconftool-2: command not found
Using config source  for schema installation
Using $(sysconfdir)/gconf/schemas as install directory for schema files
checking for gstreamer-1.0... yes
checking for gstreamer-video-1.0... yes
checking for farstream-0.2 >= 0.2.7... no
checking for libidn >= 0.0.0... yes
checking for avahi-client avahi-glib... yes
checking avahi-client/client.h usability... yes
checking avahi-client/client.h presence... yes
checking for avahi-client/client.h... yes
checking avahi-glib/glib-malloc.h usability... yes
checking avahi-glib/glib-malloc.h presence... yes
checking for avahi-glib/glib-malloc.h... yes
checking for avahi_client_new in -lavahi-client... yes
checking for silcclient >= 1.1... no
checking for silcclient... no
checking for silc... no
checking for libgadu >= 1.12.0... no
checking for gnutls_certificate_set_x509_system_trust in -lgnutls... no
checking for gnutls >= 2.10.0... no
checking sys/utsname.h usability... yes
checking sys/utsname.h presence... yes
checking for sys/utsname.h... yes
checking for uname... yes
checking for -Waggregate-return option to gcc... yes
checking for -Wcast-align option to gcc... yes
checking for -Wdeclaration-after-statement option to gcc... yes
checking for -Wendif-labels option to gcc... yes
checking for -Werror-implicit-function-declaration option to gcc... yes
checking for -Wextra -Wno-unused-parameter option to gcc... yes
checking for -Wformat-security option to gcc... yes
checking for -Werror=format-security option to gcc... yes
checking for -Winit-self option to gcc... yes
checking for -Wmissing-declarations option to gcc... yes
checking for -Wmissing-noreturn option to gcc... yes
checking for -Wmissing-prototypes option to gcc... yes
checking for -Wpointer-arith option to gcc... yes
checking for -Wundef option to gcc... yes
checking for FORTIFY_SOURCE support... no
checking for pidgin... no
checking for dbus-binding-tool... yes
checking for dbus-1 >= 0.60 dbus-glib-1 >= 0.60... yes
checking for python... /nix/store/gsh2aczsl43fq0iidyj578js53xyyfcv-python-2.7.18/bin/python
checking location of the D-Bus services directory... ${datarootdir}/dbus-1/services
Building with D-Bus support
checking for perl... /nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl
checking for Perl compile flags... ok
checking for libperl... checking for perl_run... yes
checking EXTERN.h usability... yes
checking EXTERN.h presence... yes
checking for EXTERN.h... yes
checking for perl.h... yes
checking for perl... perl
checking for perl module ExtUtils::MakeMaker... ok
checking for Perl_eval_pv... no
checking for old perl... no
checking for DynaLoader.a... no
checking for GnuTLS includes... ""
checking gnutls/gnutls.h usability... no
checking gnutls/gnutls.h presence... no
checking for gnutls/gnutls.h... no
checking for GnuTLS libraries... no
checking for Mozilla nspr4 includes in /nix/store/q661k94kbq865nrvwail0ql66wjx66l3-nspr-4.29-dev/include/nspr... ""
checking nspr.h usability... yes
checking nspr.h presence... yes
checking for nspr.h... yes
checking prio.h usability... yes
checking prio.h presence... yes
checking for prio.h... yes
checking for Mozilla nspr libraries... yes
checking for Mozilla nss3 includes in /nix/store/vlq7jbksx01byllxni7ygjz65gydrk3s-nss-3.59-dev/include/nss... ""
checking nss.h usability... yes
checking nss.h presence... yes
checking for nss.h... yes
checking ssl.h usability... yes
checking ssl.h presence... yes
checking for ssl.h... yes
checking smime.h usability... yes
checking smime.h presence... yes
checking for smime.h... yes
checking for Mozilla nss libraries... yes
checking for snprintf... yes
checking for connect... (cached) yes
checking for sasl_client_init in -lsasl2... yes
checking for me pot o' gold... no
checking for gethostid... yes
checking for lrand48... yes
checking for timegm... yes
checking for memcpy... yes
checking for memmove... yes
checking for random... yes
checking for strchr... yes
checking for strerror... yes
checking for vprintf... yes
checking malloc.h usability... no
checking malloc.h presence... no
checking for malloc.h... no
checking paths.h usability... yes
checking paths.h presence... yes
checking for paths.h... yes
checking sgtty.h usability... yes
checking sgtty.h presence... yes
checking for sgtty.h... yes
checking stdarg.h usability... yes
checking stdarg.h presence... yes
checking for stdarg.h... yes
checking sys/cdefs.h usability... yes
checking sys/cdefs.h presence... yes
checking for sys/cdefs.h... yes
checking sys/file.h usability... yes
checking sys/file.h presence... yes
checking for sys/file.h... yes
checking sys/filio.h usability... yes
checking sys/filio.h presence... yes
checking for sys/filio.h... yes
checking sys/ioctl.h usability... yes
checking sys/ioctl.h presence... yes
checking for sys/ioctl.h... yes
checking sys/msgbuf.h usability... yes
checking sys/msgbuf.h presence... yes
checking for sys/msgbuf.h... yes
checking sys/select.h usability... yes
checking sys/select.h presence... yes
checking for sys/select.h... yes
checking sys/uio.h usability... yes
checking sys/uio.h presence... yes
checking for sys/uio.h... yes
checking for sys/utsname.h... (cached) yes
checking for sys/wait.h... (cached) yes
checking termios.h usability... yes
checking termios.h presence... yes
checking for termios.h... yes
checking sys/param.h usability... yes
checking sys/param.h presence... yes
checking for sys/param.h... yes
checking for sys/sysctl.h... yes
checking sys/socket.h usability... yes
checking sys/socket.h presence... yes
checking for sys/socket.h... yes
checking for struct tm.tm_zone... yes
checking for timezone external... yes
checking for altzone external... no
checking for daylight external... yes
checking for tm_gmtoff in struct tm... yes
checking whether va_lists can be copied by value... no
checking for check >= 0.9.4... no
no, testing is disabled
checking for doxygen... false
configure: WARNING: *** Doxygen not found, docs will not be available
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating Doxyfile
config.status: creating doc/Makefile
config.status: creating doc/pidgin.1
config.status: creating doc/finch.1
config.status: creating m4macros/Makefile
config.status: creating pidgin.apspec
config.status: creating pidgin/Makefile
config.status: creating pidgin/data/pidgin.desktop.in
config.status: creating pidgin/data/pidgin.pc
config.status: creating pidgin/data/pidgin-uninstalled.pc
config.status: creating pidgin/data/pidgin-2.pc
config.status: creating pidgin/data/pidgin-2-uninstalled.pc
config.status: creating pidgin/pixmaps/Makefile
config.status: creating pidgin/pixmaps/emotes/default/24/Makefile
config.status: creating pidgin/pixmaps/emotes/none/Makefile
config.status: creating pidgin/pixmaps/emotes/small/16/Makefile
config.status: creating pidgin/plugins/Makefile
config.status: creating pidgin/plugins/cap/Makefile
config.status: creating pidgin/plugins/disco/Makefile
config.status: creating pidgin/plugins/gestures/Makefile
config.status: creating pidgin/plugins/gevolution/Makefile
config.status: creating pidgin/plugins/musicmessaging/Makefile
config.status: creating pidgin/plugins/perl/Makefile
config.status: creating pidgin/plugins/perl/common/Makefile.PL
config.status: creating pidgin/plugins/ticker/Makefile
config.status: creating libpurple/data/gconf/Makefile
config.status: creating libpurple/data/purple.pc
config.status: creating libpurple/data/purple-uninstalled.pc
config.status: creating libpurple/data/purple-2.pc
config.status: creating libpurple/data/purple-2-uninstalled.pc
config.status: creating libpurple/ciphers/Makefile
config.status: creating libpurple/example/Makefile
config.status: creating libpurple/plugins/Makefile
config.status: creating libpurple/plugins/mono/Makefile
config.status: creating libpurple/plugins/mono/api/Makefile
config.status: creating libpurple/plugins/mono/loader/Makefile
config.status: creating libpurple/plugins/perl/Makefile
config.status: creating libpurple/plugins/perl/common/Makefile.PL
config.status: creating libpurple/plugins/ssl/Makefile
config.status: creating libpurple/plugins/tcl/Makefile
config.status: creating libpurple/Makefile
config.status: creating libpurple/protocols/Makefile
config.status: creating libpurple/protocols/bonjour/Makefile
config.status: creating libpurple/protocols/gg/Makefile
config.status: creating libpurple/protocols/irc/Makefile
config.status: creating libpurple/protocols/jabber/Makefile
config.status: creating libpurple/protocols/novell/Makefile
config.status: creating libpurple/protocols/null/Makefile
config.status: creating libpurple/protocols/oscar/Makefile
config.status: creating libpurple/protocols/sametime/Makefile
config.status: creating libpurple/protocols/silc/Makefile
config.status: creating libpurple/protocols/silc10/Makefile
config.status: creating libpurple/protocols/simple/Makefile
config.status: creating libpurple/protocols/zephyr/Makefile
config.status: creating libpurple/tests/Makefile
config.status: creating libpurple/purple.h
config.status: creating libpurple/version.h
config.status: creating share/sounds/Makefile
config.status: creating share/ca-certs/Makefile
config.status: creating finch/finch.pc
config.status: creating finch/Makefile
config.status: creating finch/plugins/Makefile
config.status: creating po/Makefile.in
config.status: creating pidgin.spec
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing default-1 commands
config.status: executing po/stamp-it commands

pidgin 2.14.1

Build GTK+ 2.x UI............. : yes
Build console UI.............. : yes
Build for X11................. : yes

Enable Gestures............... : yes
Protocols to build dynamically : bonjour gg irc jabber novell oscar simple zephyr
Protocols to link statically.. :

Build with GStreamer support.. : yes
Build for GStreamer version... : 1.0
Build with D-Bus support...... : yes
Build with voice and video.... : no
D-Bus services directory...... : /nix/store/jjms71has1i8vfmxbyhmn6knmcaia0z9-pidgin-2.14.1/share/dbus-1/services
Build with GNU Libidn......... : yes
Build with NetworkManager..... : no
SSL Library/Libraries......... : Mozilla NSS
Build with Cyrus SASL support. : yes
Use kerberos 4 with zephyr.... : no
Use external libzephyr........ : no
Use external libgadu.......... : no
Install pixmaps............... : yes
Old tray icon compatibility... : no
Install translations.......... : yes
Has you....................... : yes

Use XScreenSaver Extension.... : yes
Use X Session Management...... : yes
Use startup notification...... : yes
Build with GtkSpell support... : no
Build Unity integration plugin.: no

Build with plugin support..... : yes
Build with Mono support....... : no
Build with Perl support....... : yes
Build with Tcl support........ : no
Build with Tk support......... : no

Print debugging messages...... : no

Pidgin will be installed in /nix/store/jjms71has1i8vfmxbyhmn6knmcaia0z9-pidgin-2.14.1/bin.

configure complete, now type 'make'

@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4 SHELL=/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash
make  all-recursive
make[1]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1'
Making all in .
make[2]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1'
  GEN      package_revision_raw.txt
  GEN      package_revision.h
make[2]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1'
Making all in libpurple
make[2]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
  GEN      dbus-bindings.c
  GEN      dbus-signals.c
  GEN      dbus-types.c
  GEN      dbus-types.h
  GEN      purple-client-bindings.c
  GEN      purple-client-bindings.h
make  all-recursive
make[3]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
Making all in plugins
make[4]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins'
Making all in perl
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl'
  CC       perl.lo
  CC       perl-common.lo
  CC       perl-handlers.lo
Generating a Unix-style Makefile
Writing Makefile for Purple
Writing MYMETA.yml and MYMETA.json
make[6]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common'
Running Mkbootstrap for Purple ()
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Account.xs > Account.xsc
chmod 644 "Purple.bs"
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  AccountOpts.xs > AccountOpts.xsc
cp Purple.pm blib/lib/Purple.pm
AutoSplitting blib/lib/Purple.pm (blib/lib/auto/Purple)
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  BuddyIcon.xs > BuddyIcon.xsc
  CCLD     perl.la
mv BuddyIcon.xsc BuddyIcon.c
mv AccountOpts.xsc AccountOpts.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  BuddyList.xs > BuddyList.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Certificate.xs > Certificate.xsc
mv Account.xsc Account.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Cipher.xs > Cipher.xsc
mv Certificate.xsc Certificate.c
mv Cipher.xsc Cipher.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Cmds.xs > Cmds.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Connection.xs > Connection.xsc
mv BuddyList.xsc BuddyList.c
mv Connection.xsc Connection.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Conversation.xs > Conversation.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Core.xs > Core.xsc
mv Cmds.xsc Cmds.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Debug.xs > Debug.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  FT.xs > FT.xsc
mv Core.xsc Core.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Idle.xs > Idle.xsc
mv FT.xsc FT.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  ImgStore.xs > ImgStore.xsc
mv Debug.xsc Debug.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Log.xs > Log.xsc
mv Idle.xsc Idle.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Network.xs > Network.xsc
mv ImgStore.xsc ImgStore.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Notify.xs > Notify.xsc
mv Conversation.xsc Conversation.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Plugin.xs > Plugin.xsc
mv Network.xsc Network.c
mv Log.xsc Log.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  PluginPref.xs > PluginPref.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Pounce.xs > Pounce.xsc
mv Notify.xsc Notify.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Prefs.xs > Prefs.xsc
mv Pounce.xsc Pounce.c
mv Plugin.xsc Plugin.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Privacy.xs > Privacy.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Proxy.xs > Proxy.xsc
mv PluginPref.xsc PluginPref.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Prpl.xs > Prpl.xsc
mv Privacy.xsc Privacy.c
mv Prpl.xsc Prpl.c
mv Proxy.xsc Proxy.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Purple.xs > Purple.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Request.xs > Request.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Roomlist.xs > Roomlist.xsc
mv Prefs.xsc Prefs.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  SSLConn.xs > SSLConn.xsc
mv Purple.xsc Purple.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  SavedStatuses.xs > SavedStatuses.xsc
mv Roomlist.xsc Roomlist.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Server.xs > Server.xsc
mv SSLConn.xsc SSLConn.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Signal.xs > Signal.xsc
mv Request.xsc Request.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Smiley.xs > Smiley.xsc
mv SavedStatuses.xsc SavedStatuses.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Sound.xs > Sound.xsc
mv Signal.xsc Signal.c
mv Server.xsc Server.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Status.xs > Status.xsc
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Stringref.xs > Stringref.xsc
mv Smiley.xsc Smiley.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Util.xs > Util.xsc
mv Sound.xsc Sound.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  Whiteboard.xs > Whiteboard.xsc
mv Stringref.xsc Stringref.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" "/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/xsubpp"  -typemap '/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/ExtUtils/typemap' -typemap '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common/typemap'  XMLNode.xs > XMLNode.xsc
mv Status.xsc Status.c
"/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Purple.bs blib/arch/auto/Purple/Purple.bs 644
mv Whiteboard.xsc Whiteboard.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Account.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef AccountOpts.c
mv XMLNode.xsc XMLNode.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef BuddyIcon.c
mv Util.xsc Util.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef BuddyList.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Certificate.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Cipher.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Cmds.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Connection.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Conversation.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Core.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Debug.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef FT.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Idle.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef ImgStore.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Log.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Network.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Notify.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Plugin.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef PluginPref.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Pounce.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Prefs.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Privacy.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Proxy.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Prpl.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Purple.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Request.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Roomlist.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef SSLConn.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef SavedStatuses.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Server.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Signal.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Smiley.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Sound.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Status.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Stringref.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Util.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef Whiteboard.c
clang -c  -I. -I. -I../../../.. -I../../../../libpurple -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include -I/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/85a08x3i3nm18fcpys4jygybcbh98hsh-glib-2.66.2/lib/glib-2.0/include -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV  -I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE  -g -g -O2 -O3   -DVERSION=\"0.01\" -DXS_VERSION=\"0.01\"  "-I/nix/store/1dh52zfd3ifglz289i827afnxyipgb6s-perl-5.32.0/lib/perl5/5.32.0/darwin-thread-multi-2level/CORE"  -Wall -DPURPLE_DISABLE_DEPRECATED -DPIDGIN_DISABLE_DEPRECATED -DFINCH_DISABLE_DEPRECATED -DGNT_DISABLE_DEPRECATED -Waggregate-return  -Wdeclaration-after-statement -Wendif-labels -Werror-implicit-function-declaration -Wextra -Wno-unused-parameter -Wformat-security -Werror=format-security -Winit-self -Wmissing-declarations -Wmissing-noreturn -Wmissing-prototypes -Wpointer-arith -Wundef XMLNode.c
rm -f blib/arch/auto/Purple/Purple.bundle
cc  -mmacosx-version-min=10.12 -bundle -undefined dynamic_lookup -L/no-such-path/lib -fstack-protector-strong  Account.o AccountOpts.o BuddyIcon.o BuddyList.o Certificate.o Cipher.o Cmds.o Connection.o Conversation.o Core.o Debug.o FT.o Idle.o ImgStore.o Log.o Network.o Notify.o Plugin.o PluginPref.o Pounce.o Prefs.o Privacy.o Proxy.o Prpl.o Purple.o Request.o Roomlist.o SSLConn.o SavedStatuses.o Server.o Signal.o Smiley.o Sound.o Status.o Stringref.o Util.o Whiteboard.o XMLNode.o  -o blib/arch/auto/Purple/Purple.bundle  \
      \
  
chmod 755 blib/arch/auto/Purple/Purple.bundle
Manifying 1 pod document
make[6]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl/common'
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/perl'
Making all in ssl
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/ssl'
  CC       ssl.lo
  CC       nss_prefs_la-nss-prefs.lo
  CC       ssl_nss_la-ssl-nss.lo
  CCLD     ssl.la
  CCLD     nss-prefs.la
  CCLD     ssl-nss.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins/ssl'
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins'
  CC       ciphertest.lo
  CC       codeinline.lo
  CC       helloworld.lo
  CC       debug_example.lo
  CC       notify_example.lo
  CC       one_time_password.lo
  CC       pluginpref_example.lo
  CC       signals-test.lo
  CC       simple.lo
  CC       autoaccept.lo
  CC       buddynote.lo
  CC       idle.lo
  CC       joinpart.lo
  CC       log_reader.lo
  CC       newline.lo
  CC       offlinemsg.lo
[1mlog_reader.c:499:14: [0m[0;1;35mwarning: [0m[1massigning to 'char *' from 'const char *' discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers][0m
        tm2.tm_zone = _("(UTC)");
[0;1;32m                    ^ ~~~~~~~~~~
[0m  CC       psychic.lo
  CC       statenotify.lo
cat ./dbus-example.c | \
/nix/store/gsh2aczsl43fq0iidyj578js53xyyfcv-python-2.7.18/bin/python ../../libpurple/dbus-analyze-functions.py --export-only > dbus-example-bindings.c
cd ../../libpurple && make  dbus-types.h
make[6]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
make[6]: 'dbus-types.h' is up to date.
make[6]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
  CCLD     ciphertest.la
  CCLD     codeinline.la
  CCLD     debug_example.la
1 warning generated.
  CCLD     helloworld.la
  CCLD     notify_example.la
  CCLD     one_time_password.la
  CCLD     pluginpref_example.la
  CCLD     signals_test.la
  CCLD     simple.la
  CCLD     autoaccept.la
  CCLD     buddynote.la
  CCLD     idle.la
  CCLD     joinpart.la
  CCLD     log_reader.la
  CCLD     newline.la
  CCLD     offlinemsg.la
  CCLD     psychic.la
  CCLD     statenotify.la
  CC       dbus-example.lo
  CCLD     dbus-example.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins'
make[4]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/plugins'
Making all in protocols
make[4]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols'
Making all in bonjour
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/bonjour'
  CC       libbonjour_la-bonjour.lo
  CC       libbonjour_la-buddy.lo
  CC       libbonjour_la-jabber.lo
  CC       libbonjour_la-mdns_avahi.lo
  CC       libbonjour_la-mdns_common.lo
  CC       libbonjour_la-parser.lo
  CC       libbonjour_la-bonjour_ft.lo
  CCLD     libbonjour.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/bonjour'
Making all in gg
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/gg'
  CC       libgg_la-common.lo
  CC       libgg_la-dcc7.lo
  CC       libgg_la-dcc.lo
  CC       libgg_la-debug.lo
  CC       libgg_la-deflate.lo
  CC       libgg_la-encoding.lo
  CC       libgg_la-endian.lo
  CC       libgg_la-events.lo
  CC       libgg_la-handlers.lo
  CC       libgg_la-http.lo
  CC       libgg_la-libgadu.lo
[1mlib/handlers.c:458:37: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                msg->has_msg_id ? "msg_id" : "0", msg->msg_id,
[0;1;32m                                                  ^~~~~~~~~~~
[0m[1mlib/handlers.c:459:39: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                msg->has_conv_id ? "conv_id" : "0", msg->conv_id);
[0;1;32m                                                    ^~~~~~~~~~~~
[0m[1mlib/handlers.c:467:42: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                        "got link (id=%" PRIx64 ") \"%s\"\n", link->id, link->url);
[0;1;32m                                      ~~~~~~~~~               ^~~~~~~~
[0m[1mlib/handlers.c:567:65: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                "received GG11 event (type=%d, id=%" PRIx64 ")\n", msg->type, msg->id);
[0;1;32m                                                  ~~~~~~~~~                   ^~~~~~~
[0m[1mlib/handlers.c:1400:4: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                        msg->msg_id, msg->conv_id);
[0;1;32m                        ^~~~~~~~~~~
[0m[1mlib/handlers.c:1400:17: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                        msg->msg_id, msg->conv_id);
[0;1;32m                                     ^~~~~~~~~~~~
[0m[1mlib/handlers.c:1434:6: [0m[0;1;35mwarning: [0m[1mabsolute value function 'abs' given an argument of type 'long' but has parameter of type 'int' which may cause truncation of value [-Wabsolute-value][0m
        if (abs(msg->time - gg_server_time(gs)) > 2)
[0;1;32m            ^
[0m[1mlib/handlers.c:1434:6: [0m[0;1;30mnote: [0muse function 'labs' instead[0m
        if (abs(msg->time - gg_server_time(gs)) > 2)
[0;1;32m            ^~~
[0m[0;32m            labs
[0m[1mlib/handlers.c:2479:3: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                msg->msg_id, msg->conv_id);
[0;1;32m                ^~~~~~~~~~~
[0m[1mlib/handlers.c:2479:16: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                msg->msg_id, msg->conv_id);
[0;1;32m                             ^~~~~~~~~~~~
[0m[1mlib/handlers.c:2691:41: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                msg->dummy1, msg->time, sender, peer, msg->msg_id,
[0;1;32m                                                      ^~~~~~~~~~~
[0m[1mlib/handlers.c:2692:3: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                msg->conv_id);
[0;1;32m                ^~~~~~~~~~~~
[0m[1mlib/handlers.c:2710:20: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                        file->filesize, file->msg_id, file->url);
[0;1;32m                                        ^~~~~~~~~~~~
[0m[1mlib/libgadu.c:1448:20: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                sess, recipient, chat_id, message, is_html);
[0;1;32m                                 ^~~~~~~
[0m  CC       libgg_la-message.lo
  CC       libgg_la-network.lo
  CC       libgg_la-obsolete.lo
12 warnings generated.
  CC       libgg_la-packets.pb-c.lo
1 warning generated.
  CC       libgg_la-protobuf.lo
  CC       libgg_la-protobuf-c.lo
  CC       libgg_la-pubdir50.lo
  CC       libgg_la-pubdir.lo
  CC       libgg_la-resolver.lo
  CC       libgg_la-sha1.lo
  CC       libgg_la-tvbuff.lo
  CC       libgg_la-tvbuilder.lo
[1mlib/tvbuilder.c:356:53: [0m[0;1;35mwarning: [0m[1mformat specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat][0m
                        "int size too big (%d): %" PRIu64 "\n", val_len, value);
[0;1;32m                                                ~~~~~~~~~                ^~~~~
[0m  CC       libgg_la-gg-utils.lo
  CC       libgg_la-confer.lo
1 warning generated.
  CC       libgg_la-search.lo
  CC       libgg_la-buddylist.lo
  CC       libgg_la-gg.lo
  CCLD     libgg.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/gg'
Making all in irc
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/irc'
  CC       libirc_la-cmds.lo
  CC       libirc_la-dcc_send.lo
  CC       libirc_la-irc.lo
  CC       libirc_la-msgs.lo
[1mmsgs.c:1605:24: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (void *, int, const char **, unsigned int *)' [-Wincompatible-pointer-types][0m
        irc->sasl_cb[id].proc = irc_sasl_cb_simple;
[0;1;32m                              ^ ~~~~~~~~~~~~~~~~~~
[0m[1mmsgs.c:1610:24: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (void *, int, const char **, unsigned int *)' [-Wincompatible-pointer-types][0m
        irc->sasl_cb[id].proc = irc_sasl_cb_simple;
[0;1;32m                              ^ ~~~~~~~~~~~~~~~~~~
[0m[1mmsgs.c:1615:24: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (sasl_conn_t *, void *, int, sasl_secret_t **)' (aka 'int (struct sasl_conn *, void *, int, struct sasl_secret **)') [-Wincompatible-pointer-types][0m
        irc->sasl_cb[id].proc = irc_sasl_cb_secret;
[0;1;32m                              ^ ~~~~~~~~~~~~~~~~~~
[0m[1mmsgs.c:1620:24: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (void *, int, const char *)' [-Wincompatible-pointer-types][0m
        irc->sasl_cb[id].proc = irc_sasl_cb_log;
[0;1;32m                              ^ ~~~~~~~~~~~~~~~
[0m  CC       libirc_la-parse.lo
4 warnings generated.
  CCLD     libirc.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/irc'
Making all in jabber
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/jabber'
  CC       libjabber_la-adhoccommands.lo
  CC       libjabber_la-auth.lo
  CC       libjabber_la-auth_digest_md5.lo
  CC       libjabber_la-auth_plain.lo
[1mauth_digest_md5.c:134:2: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with memmove [-W#pragma-messages][0m
        g_memmove(a1, result, 16);
[0;1;32m        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gutils.h:322:64: [0m[0;1;30mnote: [0mexpanded from macro 'g_memmove'[0m
  G_STMT_START { memmove ((dest), (src), (len)); } G_STMT_END  GLIB_DEPRECATED_MACRO_IN_2_40_FOR(memmove)
[0;1;32m                                                               ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:571:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_40_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_40_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:159:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "memmove"
[0;1;32m     ^
[0m  CC       libjabber_la-auth_scram.lo
1 warning generated.
  CC       libjabber_la-buddy.lo
  CC       libjabber_la-bosh.lo
  CC       libjabber_la-caps.lo
In file included from buddy.c:39:
In file included from ./pep.h:28:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m[1mauth_scram.c:53:3: [0m[0;1;35mwarning: [0m[1munused variable 'server_errors' [-Wunused-const-variable][0m
} server_errors[] = {
[0;1;32m  ^
[0m[1mbuddy.c:740:23: [0m[0;1;35mwarning: [0m[1mabsolute value function 'abs' given an argument of type 'long' but has parameter of type 'int' which may cause truncation of value [-Wabsolute-value][0m
                                    abs(jbr->tz_off / (60*60)),
[0;1;32m                                    ^
[0m[1mbuddy.c:740:23: [0m[0;1;30mnote: [0muse function 'labs' instead[0m
                                    abs(jbr->tz_off / (60*60)),
[0;1;32m                                    ^~~
[0m[0;32m                                    labs
[0m[1mbuddy.c:741:23: [0m[0;1;35mwarning: [0m[1mabsolute value function 'abs' given an argument of type 'long' but has parameter of type 'int' which may cause truncation of value [-Wabsolute-value][0m
                                    abs((jbr->tz_off % (60*60)) / 60));
[0;1;32m                                    ^
[0m[1mbuddy.c:741:23: [0m[0;1;30mnote: [0muse function 'labs' instead[0m
                                    abs((jbr->tz_off % (60*60)) / 60));
[0;1;32m                                    ^~~
[0m[0;32m                                    labs
[0m1 warning generated.
  CC       libjabber_la-chat.lo
  CC       libjabber_la-data.lo
  CC       libjabber_la-disco.lo
3 warnings generated.
  CC       libjabber_la-gmail.lo
In file included from chat.c:33:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0mIn file included from disco.c:39:
In file included from ./pep.h:28:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m  CC       libjabber_la-google.lo
1 warning generated.
  CC       libjabber_la-google_presence.lo
1 warning generated.
  CC       libjabber_la-google_roster.lo
  CC       libjabber_la-google_session.lo
  CC       libjabber_la-jingleinfo.lo
  CC       libjabber_la-relay.lo
  CC       libjabber_la-ibb.lo
  CC       libjabber_la-iq.lo
  CC       libjabber_la-jabber.lo
  CC       libjabber_la-jingle.lo
  CC       libjabber_la-content.lo
  CC       libjabber_la-iceudp.lo
In file included from jabber.c:35:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m  CC       libjabber_la-rawudp.lo
[1mjingle/content.c:158:18: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        content->priv = JINGLE_CONTENT_GET_PRIVATE(content);
[0;1;32m                        ^
[0m[1mjingle/content.c:45:42: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_CONTENT_GET_PRIVATE'[0m
#define JINGLE_CONTENT_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_CONTENT, JingleContentPrivate))
[0;1;32m                                         ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:159:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/content.c:165:31: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        JingleContentPrivate *priv = JINGLE_CONTENT_GET_PRIVATE(content);
[0;1;32m                                     ^
[0m[1mjingle/content.c:45:42: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_CONTENT_GET_PRIVATE'[0m
#define JINGLE_CONTENT_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_CONTENT, JingleContentPrivate))
[0;1;32m                                         ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:163:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/iceudp.c:188:17: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        iceudp->priv = JINGLE_ICEUDP_GET_PRIVATE(iceudp);
[0;1;32m                       ^
[0m[1mjingle/iceudp.c:39:41: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_ICEUDP_GET_PRIVATE'[0m
#define JINGLE_ICEUDP_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_ICEUDP, JingleIceUdpPrivate))
[0;1;32m                                        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:167:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/iceudp.c:196:30: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        JingleIceUdpPrivate *priv = JINGLE_ICEUDP_GET_PRIVATE(iceudp);
[0;1;32m                                    ^
[0m[1mjingle/iceudp.c:39:41: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_ICEUDP_GET_PRIVATE'[0m
#define JINGLE_ICEUDP_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_ICEUDP, JingleIceUdpPrivate))
[0;1;32m                                        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:3:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/iceudp.c:317:30: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        JingleIceUdpPrivate *priv = JINGLE_ICEUDP_GET_PRIVATE(iceudp);
[0;1;32m                                    ^
[0m[1mjingle/iceudp.c:39:41: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_ICEUDP_GET_PRIVATE'[0m
#define JINGLE_ICEUDP_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_ICEUDP, JingleIceUdpPrivate))
[0;1;32m                                        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:15:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/iceudp.c:389:31: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
                JingleIceUdpPrivate *priv = JINGLE_ICEUDP_GET_PRIVATE(transport);
[0;1;32m                                            ^
[0m[1mjingle/iceudp.c:39:41: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_ICEUDP_GET_PRIVATE'[0m
#define JINGLE_ICEUDP_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_ICEUDP, JingleIceUdpPrivate))
[0;1;32m                                        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:19:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m2 warnings generated.
  CC       libjabber_la-rtp.lo
4 warnings generated.
  CC       libjabber_la-session.lo
  CC       libjabber_la-transport.lo
[1mjingle/rawudp.c:159:17: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        rawudp->priv = JINGLE_RAWUDP_GET_PRIVATE(rawudp);
[0;1;32m                       ^
[0m[1mjingle/rawudp.c:39:41: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_RAWUDP_GET_PRIVATE'[0m
#define JINGLE_RAWUDP_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_RAWUDP, JingleRawUdpPrivate))
[0;1;32m                                        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:167:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/rawudp.c:269:30: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        JingleRawUdpPrivate *priv = JINGLE_RAWUDP_GET_PRIVATE(rawudp);
[0;1;32m                                    ^
[0m[1mjingle/rawudp.c:39:41: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_RAWUDP_GET_PRIVATE'[0m
#define JINGLE_RAWUDP_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_RAWUDP, JingleRawUdpPrivate))
[0;1;32m                                        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:7:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/rawudp.c:284:30: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        JingleRawUdpPrivate *priv = JINGLE_RAWUDP_GET_PRIVATE(transport);
[0;1;32m                                    ^
[0m[1mjingle/rawudp.c:39:41: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_RAWUDP_GET_PRIVATE'[0m
#define JINGLE_RAWUDP_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_RAWUDP, JingleRawUdpPrivate))
[0;1;32m                                        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:11:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/rawudp.c:329:31: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
                JingleRawUdpPrivate *priv = JINGLE_RAWUDP_GET_PRIVATE(transport);
[0;1;32m                                            ^
[0m[1mjingle/rawudp.c:39:41: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_RAWUDP_GET_PRIVATE'[0m
#define JINGLE_RAWUDP_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_RAWUDP, JingleRawUdpPrivate))
[0;1;32m                                        ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:15:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m4 warnings generated.
  CC       libjabber_la-jutil.lo
[1mjingle/session.c:160:18: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        session->priv = JINGLE_SESSION_GET_PRIVATE(session);
[0;1;32m                        ^
[0m[1mjingle/session.c:46:42: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_SESSION_GET_PRIVATE'[0m
#define JINGLE_SESSION_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_SESSION, JingleSessionPrivate))
[0;1;32m                                         ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:159:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/session.c:167:31: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        JingleSessionPrivate *priv = JINGLE_SESSION_GET_PRIVATE(session);
[0;1;32m                                     ^
[0m[1mjingle/session.c:46:42: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_SESSION_GET_PRIVATE'[0m
#define JINGLE_SESSION_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_SESSION, JingleSessionPrivate))
[0;1;32m                                         ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:163:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mjingle/transport.c:95:20: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        transport->priv = JINGLE_TRANSPORT_GET_PRIVATE(transport);
[0;1;32m                          ^
[0m[1mjingle/transport.c:38:44: [0m[0;1;30mnote: [0mexpanded from macro 'JINGLE_TRANSPORT_GET_PRIVATE'[0m
#define JINGLE_TRANSPORT_GET_PRIVATE(obj) (G_TYPE_INSTANCE_GET_PRIVATE((obj), JINGLE_TYPE_TRANSPORT, JingleTransportPrivate))
[0;1;32m                                           ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:159:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m1 warning generated.
  CC       libjabber_la-message.lo
1 warning generated.
  CC       libjabber_la-oob.lo
2 warnings generated.
  CC       libjabber_la-parser.lo
  CC       libjabber_la-pep.lo
In file included from message.c:34:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m  CC       libjabber_la-ping.lo
  CC       libjabber_la-presence.lo
1 warning generated.
  CC       libjabber_la-roster.lo
In file included from pep.c:26:
In file included from ./pep.h:28:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m1 warning generated.
  CC       libjabber_la-si.lo
  CC       libjabber_la-stream_management.lo
  CC       libjabber_la-useravatar.lo
  CC       libjabber_la-usermood.lo
  CC       libjabber_la-usernick.lo
In file included from useravatar.c:27:
In file included from ./pep.h:28:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m1 warning generated.
  CC       libjabber_la-usertune.lo
  CC       libjabber_la-xdata.lo
In file included from usermood.c:27:
In file included from ./pep.h:28:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m1 warning generated.
  CC       libjabber_la-auth_cyrus.lo
In file included from usernick.c:27:
In file included from ./pep.h:28:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m1 warning generated.
  CC       libxmpp.lo
In file included from usertune.c:27:
In file included from ./pep.h:28:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m1 warning generated.
[1mauth_cyrus.c:190:26: [0m[0;1;35mwarning: [0m[1mcomparison of integers of different signs: 'unsigned long' and 'int' [-Wsign-compare][0m
                } else if (strlen(pos) > len && *(pos + len) == ' ') {
[0;1;32m                           ~~~~~~~~~~~ ^ ~~~
[0m[1mauth_cyrus.c:376:23: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (void *, int, const char **, const char **)' [-Wincompatible-pointer-types][0m
        js->sasl_cb[id].proc = jabber_sasl_cb_realm;
[0;1;32m                             ^ ~~~~~~~~~~~~~~~~~~~~
[0m[1mauth_cyrus.c:381:23: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (void *, int, const char **, unsigned int *)' [-Wincompatible-pointer-types][0m
        js->sasl_cb[id].proc = jabber_sasl_cb_simple;
[0;1;32m                             ^ ~~~~~~~~~~~~~~~~~~~~~
[0m[1mauth_cyrus.c:386:23: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (void *, int, const char **, unsigned int *)' [-Wincompatible-pointer-types][0m
        js->sasl_cb[id].proc = jabber_sasl_cb_simple;
[0;1;32m                             ^ ~~~~~~~~~~~~~~~~~~~~~
[0m[1mauth_cyrus.c:393:24: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (sasl_conn_t *, void *, int, sasl_secret_t **)' (aka 'int (struct sasl_conn *, void *, int, struct sasl_secret **)') [-Wincompatible-pointer-types][0m
                js->sasl_cb[id].proc = jabber_sasl_cb_secret;
[0;1;32m                                     ^ ~~~~~~~~~~~~~~~~~~~~~
[0m[1mauth_cyrus.c:399:23: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'int (*)(void)' from 'int (void *, int, const char *)' [-Wincompatible-pointer-types][0m
        js->sasl_cb[id].proc = jabber_sasl_cb_log;
[0;1;32m                             ^ ~~~~~~~~~~~~~~~~~~
[0m6 warnings generated.
  CCLD     libjabber.la
In file included from libxmpp.c:39:
[1m./message.h:80:66: [0m[0;1;35mwarning: [0m[1mduplicate 'const' declaration specifier [-Wduplicate-decl-specifier][0m
gboolean jabber_custom_smileys_isenabled(JabberStream *js, const const gchar *namespace);
[0;1;32m                                                                 ^
[0m1 warning generated.
  CCLD     libxmpp.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/jabber'
Making all in novell
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/novell'
  CC       libnovell_la-nmconn.lo
  CC       libnovell_la-nmfield.lo
  CC       libnovell_la-nmconference.lo
  CC       libnovell_la-nmcontact.lo
  CC       libnovell_la-nmevent.lo
  CC       libnovell_la-nmmessage.lo
  CC       libnovell_la-nmrequest.lo
  CC       libnovell_la-nmrtf.lo
  CC       libnovell_la-nmuser.lo
  CC       libnovell_la-nmuserrecord.lo
  CC       libnovell_la-novell.lo
  CCLD     libnovell.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/novell'
Making all in oscar
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/oscar'
  CC       liboscar_la-authorization.lo
  CC       liboscar_la-bstream.lo
  CC       liboscar_la-clientlogin.lo
  CC       liboscar_la-kerberos.lo
  CC       liboscar_la-encoding.lo
  CC       liboscar_la-family_admin.lo
  CC       liboscar_la-family_alert.lo
  CC       liboscar_la-family_auth.lo
  CC       liboscar_la-family_bart.lo
  CC       liboscar_la-family_bos.lo
  CC       liboscar_la-family_buddy.lo
  CC       liboscar_la-family_chat.lo
  CC       liboscar_la-family_chatnav.lo
  CC       liboscar_la-family_icq.lo
  CC       liboscar_la-family_icbm.lo
  CC       liboscar_la-family_locate.lo
  CC       liboscar_la-family_oservice.lo
  CC       liboscar_la-family_popup.lo
  CC       liboscar_la-family_feedbag.lo
  CC       liboscar_la-family_stats.lo
  CC       liboscar_la-family_userlookup.lo
  CC       liboscar_la-flap_connection.lo
  CC       liboscar_la-misc.lo
  CC       liboscar_la-msgcookie.lo
  CC       liboscar_la-odc.lo
  CC       liboscar_la-oft.lo
  CC       liboscar_la-oscar.lo
  CC       liboscar_la-oscar_data.lo
  CC       liboscar_la-peer.lo
  CC       liboscar_la-peer_proxy.lo
  CC       liboscar_la-rxhandlers.lo
  CC       liboscar_la-snac.lo
  CC       liboscar_la-tlv.lo
  CC       liboscar_la-userinfo.lo
  CC       liboscar_la-util.lo
  CC       liboscar_la-visibility.lo
  CC       libaim.lo
  CC       libicq.lo
  CCLD     liboscar.la
  CCLD     libaim.la
  CCLD     libicq.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/oscar'
Making all in simple
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/simple'
  CC       libsimple_la-simple.lo
  CC       libsimple_la-sipmsg.lo
  CCLD     libsimple.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/simple'
Making all in zephyr
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/zephyr'
  CC       libzephyr_la-ZAsyncLocate.lo
  CC       libzephyr_la-ZCkAuth.lo
  CC       libzephyr_la-ZCkIfNot.lo
  CC       libzephyr_la-ZClosePort.lo
  CC       libzephyr_la-ZCmpUID.lo
  CC       libzephyr_la-ZCmpUIDP.lo
  CC       libzephyr_la-ZFlsLocs.lo
  CC       libzephyr_la-ZFlsSubs.lo
  CC       libzephyr_la-ZFmtAuth.lo
  CC       libzephyr_la-ZFmtList.lo
  CC       libzephyr_la-ZFmtNotice.lo
  CC       libzephyr_la-ZFmtRaw.lo
  CC       libzephyr_la-ZFmtRawLst.lo
  CC       libzephyr_la-ZFmtSmRLst.lo
  CC       libzephyr_la-ZFmtSmRaw.lo
  CC       libzephyr_la-ZFreeNot.lo
  CC       libzephyr_la-ZGetLocs.lo
  CC       libzephyr_la-ZGetSender.lo
  CC       libzephyr_la-ZGetSubs.lo
  CC       libzephyr_la-ZGetWGPort.lo
  CC       libzephyr_la-ZIfNotice.lo
  CC       libzephyr_la-ZInit.lo
  CC       libzephyr_la-ZLocations.lo
  CC       libzephyr_la-ZMakeAscii.lo
  CC       libzephyr_la-ZMkAuth.lo
  CC       libzephyr_la-ZNewLocU.lo
  CC       libzephyr_la-ZOpenPort.lo
  CC       libzephyr_la-ZParseNot.lo
  CC       libzephyr_la-ZPeekIfNot.lo
  CC       libzephyr_la-ZPeekNot.lo
  CC       libzephyr_la-ZPeekPkt.lo
  CC       libzephyr_la-ZPending.lo
  CC       libzephyr_la-ZReadAscii.lo
  CC       libzephyr_la-ZRecvNot.lo
  CC       libzephyr_la-ZRecvPkt.lo
  CC       libzephyr_la-ZRetSubs.lo
  CC       libzephyr_la-ZSendList.lo
  CC       libzephyr_la-ZSendNot.lo
  CC       libzephyr_la-ZSendPkt.lo
  CC       libzephyr_la-ZSendRLst.lo
  CC       libzephyr_la-ZSendRaw.lo
  CC       libzephyr_la-ZSetDest.lo
  CC       libzephyr_la-ZSetFD.lo
  CC       libzephyr_la-ZSetSrv.lo
  CC       libzephyr_la-ZSubs.lo
  CC       libzephyr_la-ZVariables.lo
  CC       libzephyr_la-ZWait4Not.lo
  CC       libzephyr_la-ZhmStat.lo
  CC       libzephyr_la-Zinternal.lo
  CC       libzephyr_la-error_message.lo
  CC       libzephyr_la-et_name.lo
  CC       libzephyr_la-init_et.lo
  CC       libzephyr_la-zephyr_err.lo
  CC       libzephyr_la-zephyr.lo
[1mzephyr.c:2198:7: [0m[0;1;35mwarning: [0m[1mlogical not is only applied to the left hand side of this comparison [-Wlogical-not-parentheses][0m
                if (! ZSendNotice(&notice, ZAUTH) == ZERR_NONE) {
[0;1;32m                    ^                             ~~
[0m[1mzephyr.c:2198:7: [0m[0;1;30mnote: [0madd parentheses after the '!' to evaluate the comparison first[0m
                if (! ZSendNotice(&notice, ZAUTH) == ZERR_NONE) {
[0;1;32m                    ^
[0m[0;32m                      (                                       )
[0m[1mzephyr.c:2198:7: [0m[0;1;30mnote: [0madd parentheses around left hand side expression to silence this warning[0m
                if (! ZSendNotice(&notice, ZAUTH) == ZERR_NONE) {
[0;1;32m                    ^
[0m[0;32m                    (                            )
[0m1 warning generated.
  CCLD     libzephyr.la
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols/zephyr'
make[5]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols'
make[5]: Nothing to be done for 'all-am'.
make[5]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols'
make[4]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/protocols'
Making all in ciphers
make[4]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/ciphers'
  CC       des.lo
  CC       gchecksum.lo
  CC       hmac.lo
  CC       md4.lo
  CC       md5.lo
  CC       rc4.lo
  CC       sha1.lo
  CC       sha256.lo
  CCLD     libpurple-ciphers.la
/nix/store/9nl3fcrs1xzszq57iwlf60xz2ydzbj8n-cctools-port-949.0.1/bin/ranlib: file: .libs/libpurple-ciphers.a(md5.o) has no symbols
/nix/store/9nl3fcrs1xzszq57iwlf60xz2ydzbj8n-cctools-port-949.0.1/bin/ranlib: file: .libs/libpurple-ciphers.a(sha1.o) has no symbols
/nix/store/9nl3fcrs1xzszq57iwlf60xz2ydzbj8n-cctools-port-949.0.1/bin/ranlib: file: .libs/libpurple-ciphers.a(sha256.o) has no symbols
ranlib: file: .libs/libpurple-ciphers.a(md5.o) has no symbols
ranlib: file: .libs/libpurple-ciphers.a(sha1.o) has no symbols
ranlib: file: .libs/libpurple-ciphers.a(sha256.o) has no symbols
make[4]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple/ciphers'
Making all in .
make[4]: Entering directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
  CC       purple-client-example.o
  CC       purple-client.lo
  CC       account.lo
  CC       accountopt.lo
  CC       blist.lo
  CC       buddyicon.lo
  CC       certificate.lo
  CC       cipher.lo
  CC       circbuffer.lo
  CC       cmds.lo
  CC       connection.lo
  CC       conversation.lo
  CC       core.lo
  CC       debug.lo
  CC       desktopitem.lo
  CC       eventloop.lo
  CC       ft.lo
  CC       glibcompat.lo
  CC       idle.lo
  CC       imgstore.lo
  CC       log.lo
  CC       backend-fs2.lo
  CC       backend-iface.lo
  CC       candidate.lo
  CC       codec.lo
[1mmedia/candidate.c:88:4: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
                        PURPLE_MEDIA_CANDIDATE_GET_PRIVATE(info);
[0;1;32m                        ^
[0m[1mmedia/candidate.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CANDIDATE_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:37:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/candidate.c:106:4: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
                        PURPLE_MEDIA_CANDIDATE_GET_PRIVATE(info);
[0;1;32m                        ^
[0m[1mmedia/candidate.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CANDIDATE_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:41:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/candidate.c:122:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CANDIDATE_GET_PRIVATE(object);
[0;1;32m               ^
[0m[1mmedia/candidate.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CANDIDATE_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:46:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/candidate.c:180:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CANDIDATE_GET_PRIVATE(object);
[0;1;32m               ^
[0m[1mmedia/candidate.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CANDIDATE_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:53:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/candidate.c:348:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CANDIDATE_GET_PRIVATE(candidate);
[0;1;32m               ^
[0m[1mmedia/candidate.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CANDIDATE_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:59:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m  CC       enum-types.lo
  CC       media.lo
5 warnings generated.
  CC       mediamanager.lo
[1mmedia/codec.c:74:4: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
                        PURPLE_MEDIA_CODEC_GET_PRIVATE(info);
[0;1;32m                        ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:68:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/codec.c:83:4: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
                        PURPLE_MEDIA_CODEC_GET_PRIVATE(info);
[0;1;32m                        ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:72:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/codec.c:101:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CODEC_GET_PRIVATE(object);
[0;1;32m               ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:77:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/codec.c:137:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CODEC_GET_PRIVATE(object);
[0;1;32m               ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:84:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/codec.c:286:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CODEC_GET_PRIVATE(codec);
[0;1;32m               ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:97:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/codec.c:303:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CODEC_GET_PRIVATE(codec);
[0;1;32m               ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:106:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/codec.c:323:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CODEC_GET_PRIVATE(codec);
[0;1;32m               ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:112:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/codec.c:346:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CODEC_GET_PRIVATE(codec);
[0;1;32m               ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:116:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m[1mmedia/codec.c:397:9: [0m[0;1;35mwarning: [0m[1mDeprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages][0m
        priv = PURPLE_MEDIA_CODEC_GET_PRIVATE(codec);
[0;1;32m               ^
[0m[1mmedia/codec.c:35:4: [0m[0;1;30mnote: [0mexpanded from macro 'PURPLE_MEDIA_CODEC_GET_PRIVATE'[0m
                (G_TYPE_INSTANCE_GET_PRIVATE((obj), \
[0;1;32m                 ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/gobject/gtype.h:643:145: [0m[0;1;30mnote: [0mexpanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'[0m
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
[0;1;32m                                                                                                                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gversionmacros.h:853:49: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'[0m
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
[0;1;32m                                                ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:994:38: [0m[0;1;30mnote: [0mexpanded from macro 'GLIB_DEPRECATED_MACRO_FOR'[0m
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
[0;1;32m                                     ^
[0m[1m/nix/store/mfvl07m087djpi8li7sbzbwf349ka18s-glib-2.66.2-dev/include/glib-2.0/glib/gmacros.h:992:33: [0m[0;1;30mnote: [0mexpanded from macro '_GLIB_GNUC_DO_PRAGMA'[0m
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
[0;1;32m                                ^
[0m[1m<scratch space>:120:6: [0m[0;1;30mnote: [0mexpanded from here[0m
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
[0;1;32m     ^
[0m  CC       mime.lo
9 warnings generated.
  CC       nat-pmp.lo
  CC       network.lo
[1mmediamanager.c:2242:18: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        for (i = manager->priv->elements; i && !done;) {
[0;1;32m                 ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2311:9: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        manager->priv->device_monitor = gst_device_monitor_new();
[0;1;32m        ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2313:42: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        bus = gst_device_monitor_get_bus(manager->priv->device_monitor);
[0;1;32m                                         ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2318:39: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        gst_device_monitor_add_filter(manager->priv->device_monitor, NULL, NULL);
[0;1;32m                                      ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2320:34: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        gst_device_monitor_start(manager->priv->device_monitor);
[0;1;32m                                 ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2322:44: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        i = gst_device_monitor_get_devices(manager->priv->device_monitor);
[0;1;32m                                           ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m[1mmediamanager.c:2339:18: [0m[0;1;31merror: [0m[1mincomplete definition of type 'struct _PurpleMediaManager'[0m
        for (i = manager->priv->elements; i; i = i->next) {
[0;1;32m                 ~~~~~~~^
[0m[1m./media.h:242:8: [0m[0;1;30mnote: [0mforward declaration of 'struct _PurpleMediaManager'[0m
struct _PurpleMediaManager *purple_media_get_manager(PurpleMedia *media);
[0;1;32m       ^
[0m7 errors generated.
make[4]: *** [Makefile:1159: mediamanager.lo] Error 1
make[4]: *** Waiting for unfinished jobs....
[1mnat-pmp.c:327:56: [0m[0;1;35mwarning: [0m[1mformat specifies type 'int' but the argument has type '__darwin_time_t' (aka 'long') [-Wformat][0m
        purple_debug_info("nat-pmp", "\tTimeout: %ds %dus\n", req_timeout.tv_sec, req_timeout.tv_usec);
[0;1;32m                                                 ~~           ^~~~~~~~~~~~~~~~~~
[0m[0;32m                                                 %ld
[0m[1mnat-pmp.c:448:56: [0m[0;1;35mwarning: [0m[1mformat specifies type 'int' but the argument has type '__darwin_time_t' (aka 'long') [-Wformat][0m
        purple_debug_info("nat-pmp", "\tTimeout: %ds %dus\n", req_timeout.tv_sec, req_timeout.tv_usec);
[0;1;32m                                                 ~~           ^~~~~~~~~~~~~~~~~~
[0m[0;32m                                                 %ld
[0m2 warnings generated.
make[4]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
make[3]: *** [Makefile:1272: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
make[2]: *** [Makefile:893: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1/libpurple'
make[1]: *** [Makefile:638: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-pidgin-2.14.1.drv-0/pidgin-2.14.1'
make: *** [Makefile:542: all] Error 2
````
