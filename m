From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zbar: 0.23.90 -> 0.23.92 (+ enable checkPhase)
Date: Thu, 20 Apr 2023 23:59:36 +0000
Message-ID: <226968.c1517075234@nixpkgs.nixlore.dev>
In-Reply-To: <226968@nixpkgs.nixlore.dev>
References: <226968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226968#issuecomment-1517075234
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on macos 10.15:
```
make[3]: Entering directory '/private/tmp/nix-build-zbar-0.23.92.drv-0/source'
  CC       test/test_images.o
  CXX      test/test_cpp.o
  CC       test/test_decode-test_decode.o
  CXX      test/test_cpp_img.o
  CC       test/test_proc.o
  CC       test/test_jpeg.o
  CC       test/test_convert.o
test/test_jpeg.c:25:10: fatal error: 'argp.h' file not found
#include <argp.h>
         ^~~~~~~~
test/test_decode.c:24:10: fatal error: 'argp.h' file not found
#include <argp.h>
         ^~~~~~~~
```
ofborg seems to agree.
