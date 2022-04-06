From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.7.5 -> 1.8.1
Date: Wed, 06 Apr 2022 20:08:28 +0000
Message-ID: <166452.c1090725613@nixpkgs.nixlore.dev>
In-Reply-To: <166452@nixpkgs.nixlore.dev>
References: <166452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1090725613
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
  CCLD     bz2.la
ld: unknown option: -z
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [Makefile:741: heif.la] Error 1
make[4]: *** Waiting for unfinished jobs....
  CCLD     lzma.la
ld: unknown option: -z
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [Makefile:765: svg.la] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-imlib2-1.8.1.drv-0/imlib2-1.8.1/src/modules/loaders'
make[3]: *** [Makefile:401: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-imlib2-1.8.1.drv-0/imlib2-1.8.1/src/modules'
make[2]: *** [Makefile:401: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-imlib2-1.8.1.drv-0/imlib2-1.8.1/src'
make[1]: *** [Makefile:523: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-imlib2-1.8.1.drv-0/imlib2-1.8.1'
make: *** [Makefile:430: all] Error 2
builder for '/nix/store/9h4qw6713796w2jk1adj4m7qqm8f0b27-imlib2-1.8.1.drv' failed with exit code 2
```

Edit: this doesn't occur with the HEIF/SVG commit reverted
