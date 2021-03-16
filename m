From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmv: 1.01b -> 2.0
Date: Tue, 16 Mar 2021 12:52:08 +0000
Message-ID: <116518.c800232102@nixpkgs.nixlore.dev>
In-Reply-To: <116518@nixpkgs.nixlore.dev>
References: <116518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116518#issuecomment-800232102
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails

build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/q4j5szj838h1wmkb31dxf4jbcfk5471b-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 1615898705 of file source/opts.ggo
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
aclocal: warning: couldn't open directory 'm4': No such file or directory
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/hm8xfxprfk4l1msb9hpjwgydilbqlvl5-autoconf-2.70/bin/autoconf --force
configure.ac:29: warning: The macro `AC_PROG_CC_C99' is obsolete.
configure.ac:29: You should run autoupdate.
./lib/autoconf/c.m4:1621: AC_PROG_CC_C99 is expanded from...
configure.ac:29: the top level
configure.ac:33: warning: The macro `AC_GNU_SOURCE' is obsolete.
configure.ac:33: You should run autoupdate.
./lib/autoconf/specific.m4:312: AC_GNU_SOURCE is expanded from...
configure.ac:33: the top level
configure.ac:33: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
./lib/autoconf/specific.m4:312: AC_GNU_SOURCE is expanded from...
configure.ac:33: the top level
configure.ac:76: warning: The macro `AC_CONFIG_HEADER' is obsolete.
configure.ac:76: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.ac:76: the top level
configure.ac:77: warning: AC_OUTPUT should be used without arguments.
configure.ac:77: You should run autoupdate.
autoreconf: running: /nix/store/hm8xfxprfk4l1msb9hpjwgydilbqlvl5-autoconf-2.70/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:31: installing 'build-aux/ar-lib'
configure.ac:29: installing 'build-aux/compile'
configure.ac:25: installing 'build-aux/install-sh'
configure.ac:25: installing 'build-aux/missing'
Makefile.am: installing './INSTALL'
configure.ac:77: error: required file 'lib/Makefile.in' not found
Makefile.am: installing 'build-aux/depcomp'
Makefile.am:22: error: required directory ./lib does not exist
autoreconf: error: automake failed with exit status: 1
```
