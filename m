From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.21.2 -> 3.22.1
Date: Fri, 03 Dec 2021 01:55:26 +0000
Message-ID: <147818.c985149584@nixpkgs.nixlore.dev>
In-Reply-To: <147818@nixpkgs.nixlore.dev>
References: <147818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147818#issuecomment-985149584
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like a patch needs to be updated for darwin

I'm trying to build `cmake` from this PR to resolve this (on `aarch64-darwin`), but I'm getting an error while building `automake`:

```
/nix/store/814ql2bfkwdfb73rmd9fi3d9vfdjhcap-bootstrap-tools/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I. -I. -I.. -I.. -Iglib -DIN_LIBTEXTSTYLE -DLIBXML_STATIC    -I./libcroco  -DDEPENDS_ON_LIBICONV=1   -g -O2 -c -o printf-frexpl.lo printf-frexpl.c
help2man: can't get `--help' info from aclocal-1.16
Try `--no-discard-stderr' if option outputs to stderr
make: *** [Makefile:3741: doc/aclocal-1.16.1] Error 127
error: builder for '/nix/store/362537cgjg3gz74g4d3wvx533c0vc48n-automake-1.16.5.drv' failed with exit code 2;
```
