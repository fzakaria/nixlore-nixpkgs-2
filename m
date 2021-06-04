From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_u2f: 1.1.0 -> 1.1.1
Date: Fri, 04 Jun 2021 21:56:00 +0000
Message-ID: <125566.c855022380@nixpkgs.nixlore.dev>
In-Reply-To: <125566@nixpkgs.nixlore.dev>
References: <125566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125566#issuecomment-855022380
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on macos 10.15:

```
  CCLD     fuzz_format_parsers
ld: unknown option: --wrap=strdup
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:409: fuzz_format_parsers] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-pam_u2f-1.1.1.drv-0/pam_u2f-1.1.1/fuzz'
make: *** [Makefile:756: all-recursive] Error 1
builder for '/nix/store/ngbf652wbpr6nb5h9wl936irvf5gmkzw-pam_u2f-1.1.1.drv' failed with exit code 2
error: build of '/nix/store/ngbf652wbpr6nb5h9wl936irvf5gmkzw-pam_u2f-1.1.1.drv' failed
```
