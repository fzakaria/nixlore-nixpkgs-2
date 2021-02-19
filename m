From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maturin, python3Packages.setuptools-rust: add passthru test
Date: Fri, 19 Feb 2021 13:56:01 +0000
Message-ID: <113566.c782090369@nixpkgs.nixlore.dev>
In-Reply-To: <113566@nixpkgs.nixlore.dev>
References: <113566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113566#issuecomment-782090369
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests for aarch64 fail.

But not in maturin itself:

```
shrinking RPATHs of ELF executables and libraries in /nix/store/nfhilymalgcrr7m5dd3hyrq786mj7scd-which-2.21
shrinking /nix/store/nfhilymalgcrr7m5dd3hyrq786mj7scd-which-2.21/bin/which
gzipping man pages under /nix/store/nfhilymalgcrr7m5dd3hyrq786mj7scd-which-2.21/share/man/
strip is /nix/store/s1l30mimnlvy08ix18z1wc1l6lvl3iyn-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nfhilymalgcrr7m5dd3hyrq786mj7scd-which-2.21/bin 
patching script interpreter paths in /nix/store/nfhilymalgcrr7m5dd3hyrq786mj7scd-which-2.21
checking for references to /build/ in /nix/store/nfhilymalgcrr7m5dd3hyrq786mj7scd-which-2.21...
error: --- EndOfFile --- nix-build
unexpected end-of-file
```
