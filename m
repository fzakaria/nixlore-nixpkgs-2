From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Sat, 13 Mar 2021 15:24:01 +0000
Message-ID: <114567.c798505644@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-798505644
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> builder for '/nix/store/wgk6y160fwz6p10kbrd84bg059ymaa22-xfce4-terminal-0.8.10.drv' failed with exit code 1; last 10 log lines:
>   terminal/Makefile.am:91: error: MAINTAINER_MODE does not appear in AM_CONDITIONAL
>   terminal/Makefile.am: installing './depcomp'
>   /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am: error: am__fastdepCC does not appear in AM_CONDITIONAL
>   /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:   The usual way to define 'am__fastdepCC' is to add 'AC_PROG_CC'
>   /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:   to 'configure.ac' and run 'aclocal' and 'autoconf' again
>   /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am: error: AMDEP does not appear in AM_CONDITIONAL
>   /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:   The usual way to define 'AMDEP' is to add one of the compiler tests
>   /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:     AC_PROG_CC, AC_PROG_CXX, AC_PROG_OBJC, AC_PROG_OBJCXX,
>   /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:     AM_PROG_AS, AM_PROG_GCJ, AM_PROG_UPC
>   /nix/store/68b3r289fa48pnjy70qbbdywckjnigc1-automake-1.16.3/share/automake-1.16/am/depend2.am:   to 'configure.ac' and run 'aclocal' and 'autoconf' again
> ```

@jonringer Could you give more details on this failure? `xfce4-terminal` builds without problems for me. It also succeeds according to https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-791574205 and https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-787097416.
