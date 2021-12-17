From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcacard: 2.7.0 -> 2.8.1
Date: Fri, 17 Dec 2021 00:23:23 +0000
Message-ID: <150024.c996303339@nixpkgs.nixlore.dev>
In-Reply-To: <150024@nixpkgs.nixlore.dev>
References: <150024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150024#issuecomment-996303339
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/7943lp5a2k0sgxp64vz8h9z3699pkijg-libcacard-2.8.1.drv' failed with exit code 2; last 10 log lines:
    CC       src/vcardt.lo
    CC       src/vreader.lo
    CCLD     libcacard.la
  ld: unknown option: --version-script
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make[2]: *** [Makefile:1177: libcacard.la] Error 1
  make[2]: Leaving directory '/private/tmp/nix-build-libcacard-2.8.1.drv-0/libcacard-2.8.1'
  make[1]: *** [Makefile:1431: all-recursive] Error 1
  make[1]: Leaving directory '/private/tmp/nix-build-libcacard-2.8.1.drv-0/libcacard-2.8.1'
  make: *** [Makefile:939: all] Error 2
```
