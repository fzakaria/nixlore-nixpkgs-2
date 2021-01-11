From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbox: 1.1.2 -> 1.1.3
Date: Mon, 11 Jan 2021 01:06:48 +0000
Message-ID: <99581.c757578907@nixpkgs.nixlore.dev>
In-Reply-To: <99581@nixpkgs.nixlore.dev>
References: <99581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99581#issuecomment-757578907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin:
```
builder for '/nix/store/z2hb4y38h0iaym72wy21hma4pq3kpmci-termbox-1.1.3.drv' failed with exit code 2; last 10 log lines:                                                                       no configure script, doing nothing                                                                                                                                                          building                                                                                                                                                                                    build flags: SHELL=/nix/store/4n2ah3plbfnfz14wrzmz1pkfw78y9kz4-bash-4.4-p23/bin/bash prefix=/nix/store/frn8mfax71715zlipw8zxchy9ka20lh2-termbox-1.1.3
  clang -c -std=c99 -Wall -Wextra -pedantic -Wno-unused-result -fPIC -g -O3 -D_XOPEN_SOURCE  termbox.c -o termbox.o
  clang -c -std=c99 -Wall -Wextra -pedantic -Wno-unused-result -fPIC -g -O3 -D_XOPEN_SOURCE  utf8.c -o utf8.o
  ar rcs libtermbox.a termbox.o utf8.o
  clang -shared -Wl,-h,libtermbox.so.1 termbox.o utf8.o -o libtermbox.so.1.0.0
  ld: unknown option: -h
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make: *** [Makefile:20: libtermbox.so.1.0.0] Error 1
```
