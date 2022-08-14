From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: 5.1.0 -> 5.2.0
Date: Sun, 14 Aug 2022 04:34:38 +0000
Message-ID: <186561.c1214283547@nixpkgs.nixlore.dev>
In-Reply-To: <186561@nixpkgs.nixlore.dev>
References: <186561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186561#issuecomment-1214283547
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on intel darwin
```
       >   CXX      src/ccmain/libtesseract_la-ltrresultiterator.lo
       > src/arch/simddetect.cpp:39:10: fatal error: 'Accelerate/Accelerate.h' file not found
       > #include <Accelerate/Accelerate.h>
       >          ^~~~~~~~~~~~~~~~~~~~~~~~~
       > 1 error generated.
       > make[1]: *** [Makefile:5132: src/arch/libtesseract_la-simddetect.lo] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make[1]: Leaving directory '/private/tmp/nix-build-tesseract-5.2.0.drv-0/source'
       > make: *** [Makefile:8170: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/amphcr32disnkdn1vpv3zq5a7ps02m65-tesseract-5.2.0.drv'.
```
Probably just missing the framework, I'll try adding it.
