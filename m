From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Sat, 06 Mar 2021 05:29:50 +0000
Message-ID: <114567.c791877120@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-791877120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/wgk6y160fwz6p10kbrd84bg059ymaa22-xfce4-terminal-0.8.10.drv' failed with exit code 1; last 10 log lines:
  terminal/Makefile.am:91: error: MAINTAINER_MODE does not appear in AM_CONDITIONAL
  terminal/Makefile.am: installing './depcomp'
  /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am: error: am__fastdepCC does not appear in AM_CONDITIONAL
  /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:   The usual way to define 'am__fastdepCC' is to add 'AC_PROG_CC'
  /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:   to 'configure.ac' and run 'aclocal' and 'autoconf' again
  /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am: error: AMDEP does not appear in AM_CONDITIONAL
  /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:   The usual way to define 'AMDEP' is to add one of the compiler tests
  /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:     AC_PROG_CC, AC_PROG_CXX, AC_PROG_OBJC, AC_PROG_OBJCXX,
  /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:     AM_PROG_AS, AM_PROG_GCJ, AM_PROG_UPC
  /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:   to 'configure.ac' and run 'aclocal' and 'autoconf' again
```
and
```
builder for '/nix/store/2rjsw7dlq6s0f1zf89zn37rj9g3sbf1z-xmonad-log-applet-xfce4-unstable-2017-09-15.drv' failed with exit code 1; last 10 log lines:
  configure: error: Package requirements (libxfce4panel-1.0 >= 4.6.0) were not met:

  No package 'libxfce4panel-1.0' found

  Consider adjusting the PKG_CONFIG_PATH environment variable if you
  installed software in a non-standard prefix.

  Alternatively, you may set the environment variables LIBPANEL_CFLAGS
  and LIBPANEL_LIBS to avoid the need to call pkg-config.
  See the pkg-config man page for more details.
```
