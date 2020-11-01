From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: 2.13.0 -> 2.14.1
Date: Sun, 01 Nov 2020 14:35:39 +0000
Message-ID: <102318.c720098196@nixpkgs.nixlore.dev>
In-Reply-To: <102318@nixpkgs.nixlore.dev>
References: <102318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102318#issuecomment-720098196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skype4pidgin.log
```
building
gcc -I/usr/include/libpurple -DPURPLE_PLUGINS -DENABLE_NLS -Wall -pthread `pkg-config --cflags glib-2.0 gdk-pixbuf-2.0 libnotify purple dbus-glib-1` -I. -g  -pipe libskype.c -o libskype.so -shared -fPIC -DPIC
make: /bin/sh: No such file or directory
make: *** [Makefile:67: libskype.so] Error 127
```

telegram-purple.log
```
configuring
configure flags: --prefix=/nix/store/b7avxfy9pk8gykm1m2gahadd4ric8y90-telegram-purple-1.3.1
/nix/store/q1zjp9grl4w92qalkdqjs2bj5d0pf8ih-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
```

toxprpl.log
```
:$n' --trace='_AM_DEPENDENCIES:$f::$n' --trace='AM_ENABLE_SHARED:$f::$n' --trace='_LT_AC_PROG_CXXCPP:$f::$n' --trace='AC_LIBTOOL_SYS_HARD_LINK_LOCKS:$f::$n' --trace='LT_SYS_MODULE_PATH:$f::$n' --trace='LT_FUNC_ARGZ:$f::$n' --trace='_LT_AC_PROG_ECHO_BACKSLASH:$f::$n' --trace='AC_LIBTOOL_SYS_OLD_ARCHIVE:$f::$n' --trace='AC_LIBLTDL_CONVENIENCE:$f::$n' --trace='AC_LTDL_DLLIB:$f::$n' --trace='AC_LTDL_SYS_DLOPEN_DEPLIBS:$f::$n' --trace='AM_CONDITIONAL:$f::$n' --trace='LTDL_INIT:$f::$n' --trace='AC_LIBTOOL_OBJDIR:$f::$n' --trace='PKG_CHECK_MODULES:$f::$n' --trace='LT_OUTPUT:$f::$n' --trace='LT_FUNC_DLSYM_USCORE:$f::$n' --trace='AC_ENABLE_FAST_INSTALL:$f::$n' configure.ac |: No such file or directory
autoreconf: aclocal failed with exit status: 1
```

but I am rerunning because this looks like some unrelated failure.
