From: "gou4shi1" <gou4shi1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: fix missing utilities
Date: Sun, 05 Mar 2023 14:56:29 +0000
Message-ID: <219680.c1455114624@nixpkgs.nixlore.dev>
In-Reply-To: <219680@nixpkgs.nixlore.dev>
References: <219680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219680#issuecomment-1455114624
X-GitHub-Login: gou4shi1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` failed:
```
error: builder for '/nix/store/l7k78l28lb46k8q20bmny4sbyybli7ca-imagescan-3.65.0.drv' failed with exit code 2;
       last 10 log lines:
       >    41 | #error "SANE installation violates versioning portability constraints."
       >       |  ^~~~~
       > make[3]: *** [Makefile:637: backend.lo] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[3]: Leaving directory '/build/source/sane'
       > make[2]: *** [Makefile:652: all-recursive] Error 1
       > make[2]: Leaving directory '/build/source/sane'
       > make[1]: *** [Makefile:619: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:527: all] Error 2
       For full logs, run 'nix log /nix/store/l7k78l28lb46k8q20bmny4sbyybli7ca-imagescan-3.65.0.drv'.
error: 1 dependencies of derivation '/nix/store/1xa7wzr7k0p7wpgc72n3wylmzj0m7n6r-review-shell.drv' failed to build
```
why?
