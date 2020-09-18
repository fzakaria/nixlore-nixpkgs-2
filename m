From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaposix fails to build: required symbol 'socket' not found in any of libc, libsocket
Date: Fri, 18 Sep 2020 07:31:05 +0000
Message-ID: <97535.c694707364@nixpkgs.nixlore.dev>
In-Reply-To: <97535@nixpkgs.nixlore.dev>
References: <97535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97535#issuecomment-694707364
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next is merged into master, luaposix is fine again.
```
nix-build -A luajit.pkgs.luaposix
these paths will be fetched (0.14 MiB download, 1.55 MiB unpacked):
  /nix/store/d6xhhb2lc0yx54vd3mbsrr8m94r5f8j2-luajit-2.1.0-2020-08-27-luaposix-34.1.1-1
copying path '/nix/store/d6xhhb2lc0yx54vd3mbsrr8m94r5f8j2-luajit-2.1.0-2020-08-27-luaposix-34.1.1-1' from 'https://cache.nixos.org'...
/nix/store/d6xhhb2lc0yx54vd3mbsrr8m94r5f8j2-luajit-2.1.0-2020-08-27-luaposix-34.1.1-1

# nix-build -A lua.pkgs.luaposix
these derivations will be built:
  /nix/store/3gszh3ggm2lkmyl4xfl3h7ya3pn5vd4k-lua5.2-bit32-5.3.0-1.drv
  /nix/store/frqd45lk2yjxp6g77v5qlyn7isyy462v-lua5.2-luaposix-34.1.1-1.drv
these paths will be fetched (0.92 MiB download, 5.81 MiB unpacked):
  /nix/store/52dk8hmjd9grsr4limq3kwdwycd421kz-luarocks-3.2.1
  /nix/store/7l051jaikbpn06w6n2vv03yawk8r6sp3-readline-6.3p08
  /nix/store/lfr9f34v6yicdn56z5ggl57ql1v232s3-hook
  /nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4
  /nix/store/pk73wc0x32y2bmbiqiddb084w398ab6y-ncurses-6.2
copying path '/nix/store/pk73wc0x32y2bmbiqiddb084w398ab6y-ncurses-6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/7l051jaikbpn06w6n2vv03yawk8r6sp3-readline-6.3p08' from 'https://cache.nixos.org'...
copying path '/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/lfr9f34v6yicdn56z5ggl57ql1v232s3-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/52dk8hmjd9grsr4limq3kwdwycd421kz-luarocks-3.2.1' from 'https://cache.nixos.org'...
building '/nix/store/3gszh3ggm2lkmyl4xfl3h7ya3pn5vd4k-lua5.2-bit32-5.3.0-1.drv'...
unpacking sources
unpacking source archive /nix/store/p261mf2d93cnjwirpc9d22c8fjpf7gi5-bit32-5.3.0-1.src.rock

Done. You may now enter directory
bit32-5.3.0-1/lua-compat-5.2
and type 'luarocks make' to build.
source root is ./bit32-5.3.0-1/lua-compat-5.2
setting SOURCE_DATE_EPOCH to timestamp 1424298222 of file ./bit32-5.3.0-1/lua-compat-5.2/tests/testmod.c
patching sources
applying patch /nix/store/gg57wkx5q58kl94ljfr892i0q9rj2bsh-bit32.patch
patching file c-api/compat-5.2.h
configuring
building
installing

gcc -O2 -fPIC -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include -c lbitlib.c -o lbitlib.o -Ic-api
gcc -shared -o bit32.so lbitlib.o
No existing manifest. Attempting to rebuild...
bit32 5.3.0-1 is now installed in /nix/store/dw364zs0z93axv0rfnnm1ydxqyigazmk-lua5.2-bit32-5.3.0-1 (license: MIT/X11)

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dw364zs0z93axv0rfnnm1ydxqyigazmk-lua5.2-bit32-5.3.0-1
shrinking /nix/store/dw364zs0z93axv0rfnnm1ydxqyigazmk-lua5.2-bit32-5.3.0-1/lib/lua/5.2/bit32.so
strip is /nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dw364zs0z93axv0rfnnm1ydxqyigazmk-lua5.2-bit32-5.3.0-1/lib
patching script interpreter paths in /nix/store/dw364zs0z93axv0rfnnm1ydxqyigazmk-lua5.2-bit32-5.3.0-1
checking for references to /build/ in /nix/store/dw364zs0z93axv0rfnnm1ydxqyigazmk-lua5.2-bit32-5.3.0-1...
building '/nix/store/frqd45lk2yjxp6g77v5qlyn7isyy462v-lua5.2-luaposix-34.1.1-1.drv'...
unpacking sources
unpacking source archive /nix/store/q03l21sr89a1p32l73sm55wi4h25hxmp-luaposix-34.1.1-1.src.rock

Done. You may now enter directory
luaposix-34.1.1-1/luaposix-34.1.1
and type 'luarocks make' to build.
source root is ./luaposix-34.1.1-1/luaposix-34.1.1
setting SOURCE_DATE_EPOCH to timestamp 1564365135 of file ./luaposix-34.1.1-1/luaposix-34.1.1/spec/spec_helper.lua
patching sources
configuring
building
installing

/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/bin/lua build-aux/luke package="luaposix" version="34.1.1" PREFIX="/nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/luaposix-34.1.1-1-rocks/luaposix/34.1.1-1" LUA="/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/bin/lua" LUA_INCDIR="/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include" CFLAGS="-O2 -fPIC" LIBFLAG="-shared" LIB_EXTENSION="so" OBJ_EXTENSION="o" INST_LIBDIR="/nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/luaposix-34.1.1-1-rocks/luaposix/34.1.1-1/lib" INST_LUADIR="/nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/luaposix-34.1.1-1-rocks/luaposix/34.1.1-1/lua"
creating lib/posix/version.lua
creating build-aux/config.ld
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/stat.c -o linux/posix/sys/stat.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/utsname.c -o linux/posix/sys/utsname.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/time.c -o linux/posix/sys/time.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/resource.c -o linux/posix/sys/resource.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/utime.c -o linux/posix/utime.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/grp.c -o linux/posix/grp.so
gcc -O2 -fPIC -shared   -DHAVE_STATVFS -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/statvfs.c -o linux/posix/sys/statvfs.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/times.c -o linux/posix/sys/times.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/wait.c -o linux/posix/sys/wait.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/signal.c -o linux/posix/signal.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/poll.c -o linux/posix/poll.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -DHAVE_SCHED_GETSCHEDULER -D_POSIX_C_SOURCE=200809L -D_FORTIFY_SOURCE=2 -DHAVE_SCHED_H -DNDEBUG -DHAVE_SCHED_SETSCHEDULER -DPACKAGE='"luaposix"' -DVERSION='"34.1.1"' -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sched.c -o linux/posix/sched.so
gcc -O2 -fPIC -shared   -D_FORTIFY_SOURCE=2 -DVERSION='"34.1.1"' -D_POSIX_C_SOURCE=200809L -DHAVE_DECL_FDATASYNC -DPACKAGE='"luaposix"' -DHAVE_GETHOSTID -DHAVE_CRYPT_H -D_XOPEN_SOURCE=700 -DNDEBUG -DHAVE_CRYPT -DHAVE_FDATASYNC -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/unistd.c -o linux/posix/unistd.so  -lcrypt
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/glob.c -o linux/posix/glob.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/stdlib.c -o linux/posix/stdlib.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/libgen.c -o linux/posix/libgen.so
gcc -O2 -fPIC -shared   -D_POSIX_C_SOURCE=200809L -D_XOPEN_SOURCE=700 -DHAVE_NET_IF_H -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -DHAVE_LINUX_NETLINK_H -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/socket.c -o linux/posix/sys/socket.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/time.c -o linux/posix/time.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/pwd.c -o linux/posix/pwd.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/errno.c -o linux/posix/errno.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -DHAVE_POSIX_FADVISE -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/fcntl.c -o linux/posix/fcntl.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/dirent.c -o linux/posix/dirent.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/stdio.c -o linux/posix/stdio.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -DVERSION='"34.1.1"' -DHAVE_MSGRCV -DHAVE_MSGSND -D_POSIX_C_SOURCE=200809L -DPACKAGE='"luaposix"' -DNDEBUG -DHAVE_SYS_MSG_H -D_FORTIFY_SOURCE=2 -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/sys/msg.c -o linux/posix/sys/msg.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/termio.c -o linux/posix/termio.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/ctype.c -o linux/posix/ctype.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/syslog.c -o linux/posix/syslog.so
gcc -O2 -fPIC -shared   -D_XOPEN_SOURCE=700 -D_FORTIFY_SOURCE=2 -DNDEBUG -DVERSION='"34.1.1"' -DPACKAGE='"luaposix"' -D_POSIX_C_SOURCE=200809L -Iext/include -I/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/include ext/posix/fnmatch.c -o linux/posix/fnmatch.so
true -c build-aux/config.ld .
/nix/store/mvsdl5slw5idz2bh3kmbj2dx70nsq917-lua-5.2.4/bin/lua build-aux/luke install --quiet INST_LIBDIR="/nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/luaposix-34.1.1-1-rocks/luaposix/34.1.1-1/lib" INST_LUADIR="/nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/luaposix-34.1.1-1-rocks/luaposix/34.1.1-1/lua"
No existing manifest. Attempting to rebuild...
luaposix 34.1.1-1 is now installed in /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1 (license: MIT/X11)

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/utime.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sched.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/poll.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/time.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/errno.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/ctype.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/stdlib.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/fnmatch.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/fcntl.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/unistd.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/dirent.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/stat.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/utsname.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/resource.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/socket.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/time.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/statvfs.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/msg.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/times.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/sys/wait.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/stdio.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/pwd.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/libgen.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/signal.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/glob.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/syslog.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/termio.so
shrinking /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib/lua/5.2/posix/grp.so
strip is /nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1/lib
patching script interpreter paths in /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1
checking for references to /build/ in /nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1...
/nix/store/dvaycm0vz5sp6w4aj0w73iwbiwm87nh7-lua5.2-luaposix-34.1.1-1
```
