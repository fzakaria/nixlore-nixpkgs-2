From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigrok: fix c++ bindings
Date: Sat, 31 Jul 2021 04:22:52 +0000
Message-ID: <131998.c890288714@nixpkgs.nixlore.dev>
In-Reply-To: <131998@nixpkgs.nixlore.dev>
References: <131998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131998#issuecomment-890288714
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it still isn't generating?

```bash
shrinking RPATHs of ELF executables and libraries in /nix/store/pylj96k51xz7yhsnxk0zwbq6hdrhv12x-libsigrok-0.3.0
shrinking /nix/store/pylj96k51xz7yhsnxk0zwbq6hdrhv12x-libsigrok-0.3.0/lib/libsigrok.so.2.0.0
strip is /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pylj96k51xz7yhsnxk0zwbq6hdrhv12x-libsigrok-0.3.0/lib 
patching script interpreter paths in /nix/store/pylj96k51xz7yhsnxk0zwbq6hdrhv12x-libsigrok-0.3.0
checking for references to /build/ in /nix/store/pylj96k51xz7yhsnxk0zwbq6hdrhv12x-libsigrok-0.3.0...
running install tests
C++ bindings were not generated; check configure output
```
