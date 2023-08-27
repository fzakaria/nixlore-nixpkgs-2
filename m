From: "transgirllucy" <transgirllucy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rinetd
Date: Sun, 27 Aug 2023 11:09:15 +0000
Message-ID: <251766.c1694638285@nixpkgs.nixlore.dev>
In-Reply-To: <251766@nixpkgs.nixlore.dev>
References: <251766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251766#issuecomment-1694638285
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bootstrap

```
[mrtuxa@computer:~/pkgs/rinetd]$ ./bootstrap 
+ test no = yes
+ aclocal -I .auto -I .
+ autoconf
configure.ac:6: warning: The macro `AC_CONFIG_HEADER' is obsolete.
configure.ac:6: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.ac:6: the top level
configure.ac:17: warning: The macro `AC_HEADER_STDC' is obsolete.
configure.ac:17: You should run autoupdate.
./lib/autoconf/headers.m4:704: AC_HEADER_STDC is expanded from...
configure.ac:17: the top level
configure.ac:22: warning: The macro `AC_HEADER_TIME' is obsolete.
configure.ac:22: You should run autoupdate.
./lib/autoconf/headers.m4:743: AC_HEADER_TIME is expanded from...
configure.ac:22: the top level
configure.ac:34: warning: The macro `AC_TYPE_SIGNAL' is obsolete.
configure.ac:34: You should run autoupdate.
./lib/autoconf/types.m4:776: AC_TYPE_SIGNAL is expanded from...
configure.ac:34: the top level
+ test yes = yes
+ autoheader
+ test yes = yes
+ automake --foreign --add-missing --copy
configure.ac:10: installing '.auto/compile'
configure.ac:7: installing '.auto/install-sh'
configure.ac:7: installing '.auto/missing'
src/Makefile.am: installing '.auto/depcomp'
+ rm -Rf autom4te.cache
```
