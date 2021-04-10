From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Sat, 10 Apr 2021 21:41:05 +0000
Message-ID: <118897.c817205960@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-817205960
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me, macos 10.14:

```
   Compiling nom v4.2.3
   Compiling ed25519 v1.0.3
   Compiling textwrap v0.11.0
error: failed to run custom build command for `sys-info v0.6.1`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-rustup-1.23.1.drv-0/source/target/release/build/sys-info-ea7bf6b6fffae5b1/build-script-build` (exit code: 1)
--- stdout
TARGET = Some("x86_64-apple-darwin")
OPT_LEVEL = Some("3")
HOST = Some("x86_64-apple-darwin")
CC_x86_64-apple-darwin = Some("/nix/store/gn29d9r2j9hxvynl68skkbdngcad9fbb-clang-wrapper-7.1.0/bin/cc")
CFLAGS_x86_64-apple-darwin = None
CFLAGS_x86_64_apple_darwin = None
HOST_CFLAGS = None
CFLAGS = None
CRATE_CC_NO_DEFAULTS = None
DEBUG = Some("false")
CARGO_CFG_TARGET_FEATURE = Some("fxsr,sse,sse2,sse3,ssse3")

--- stderr


error occurred: No such file or directory (os error 2)
```

1.22.1 builds happily for me on this machine.
