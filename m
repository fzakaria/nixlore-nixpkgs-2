From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.12.1
Date: Sat, 13 Mar 2021 14:31:45 +0000
Message-ID: <116017.c798447481@nixpkgs.nixlore.dev>
In-Reply-To: <116017@nixpkgs.nixlore.dev>
References: <116017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116017#issuecomment-798447481
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got totally unrelated failures again

```
builder for '/nix/store/02r3nw3cmvr70r7lp3p4xjjl5jbvncbm-libtiff-4.2.0.drv' failed with exit code 2; last 10 log lines:

  The following tests FAILED:
        18 - tiffdump-miniswhite-1c-1b (Failed)
        19 - tiffinfo-minisblack-1c-16b (Failed)
       20 - tiffcp-split (Failed)
     21 - tiffcp-split-join (Failed)
        22 - tiff2pdf-miniswhite-1c-1b (Failed)
       108 - testtypes (Subprocess aborted)
  Errors while running CTest
  make: *** [Makefile:149: test] Error 8
error: --- Error --- nix-daemon
builder for '/nix/store/3gnlw2rhp5211sysi4x8ildpslblyk3r-python3.8-lxml-4.6.2.drv' failed with exit code 1; last 10 log lines:
  running build_ext
  building 'lxml.etree' extension
  creating build/temp.macosx-10.6-x86_64-3.8
  creating build/temp.macosx-10.6-x86_64-3.8/src
  creating build/temp.macosx-10.6-x86_64-3.8/src/lxml
  clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -DCYTHON_CLINE_IN_TRACEBACK=0 -Isrc/lxml -Isrc/lxml/includes -I/nix/store/180s86m4qgd4mhybxx1y2fh3vzpbcrgs-libxml2-2.9.10-dev/include/libxml2 -I/nix/store/fwmrca0zvgijjy5hygv07pr21gfpv2zp-libxslt-1.1.34-dev/include -Isrc -I/nix/store/xrrf9gx1lz45cj6ca2xb7bak6p8b8rkj-python3-3.8.8/include/python3.8 -c src/lxml/etree.c -o build/temp.macosx-10.6-x86_64-3.8/src/lxml/etree.o -w -flat_namespace
  clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.19/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.34.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1j/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-453.19/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.10/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.19/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.34.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1j/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-configd-453.19/lib build/temp.macosx-10.6-x86_64-3.8/src/lxml/etree.o -L/nix/store/h3g32s4q348irqb59vvklkbs15dmc9vg-libxml2-2.9.10/lib -L/nix/store/yppiyxw1vd553ihxxbnwlzi6033p2kld-libxslt-1.1.34/lib -L/nix/store/xrrf9gx1lz45cj6ca2xb7bak6p8b8rkj-python3-3.8.8/lib -lxslt -lexslt -lxml2 -lz -lm -o build/lib.macosx-10.6-x86_64-3.8/lxml/etree.cpython-38-darwin.so -isysroot
  clang-7: error: no such file or directory: 'x86_64-apple-darwin'
  clang-7: warning: no such sysroot directory: '-target' [-Wmissing-sysroot]
  error: command 'clang' failed with exit status 1
```
