From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Sun, 26 Feb 2023 02:11:27 +0000
Message-ID: <218143.c1445249813@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1445249813
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gegl test appears to crash, not resolved by cherry-picking #217742:

```
 32/235 gegl:simple / gegl_tile                                    ERROR            0.79s   killed by signal 6 SIGABRT
>>> ABS_TOP_SRCDIR=/build/gegl-0.4.42 GEGL_SWAP=RAM ABS_TOP_BUILDDIR=/build/gegl-0.4.42/build LD_LIBRARY_PATH=/build/gegl-0.4.42/build/gegl GEGL_PATH=/build/gegl-0.4.42/build/operations MALLOC_PERTURB_=49 /build/gegl-0.4.42/build/tests/simple/gegl-tile
 ✀  
stderr:
free(): invalid pointer

(test program exited with status code -6)

TAP parsing error: Too few tests run (expected 2, got 1)
```
