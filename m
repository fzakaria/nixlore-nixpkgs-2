From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2022.07 -> 2022.10
Date: Sun, 09 Oct 2022 19:28:44 +0000
Message-ID: <195240.c1272612372@nixpkgs.nixlore.dev>
In-Reply-To: <195240@nixpkgs.nixlore.dev>
References: <195240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195240#issuecomment-1272612372
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: the following failures with builds including TF-A happen on `nixos-unstable` too.

```
/nix/store/f056c5q5vdmn09dvnc8ziy9406b85bpr-aarch64-unknown-linux-gnu-binutils-2.39/bin/aarch64-unknown-linux-gnu-ld.bfd: warning: /build/source/build/rk3399/release/bl31/bl31.elf has a LOAD segment with RWX permissions
/nix/store/f056c5q5vdmn09dvnc8ziy9406b85bpr-aarch64-unknown-linux-gnu-binutils-2.39/bin/aarch64-unknown-linux-gnu-ld.bfd: warning: /build/source/build/rk3399/release/bl31/bl31.elf has a LOAD segment with RWX permissions
/nix/store/f056c5q5vdmn09dvnc8ziy9406b85bpr-aarch64-unknown-linux-gnu-binutils-2.39/bin/aarch64-unknown-linux-gnu-ld.bfd: warning: /build/source/build/rk3399/release/bl31/bl31.elf has a LOAD segment with RWX permissions
make: *** [Makefile:1306: /build/source/build/rk3399/release/bl31/bl31.elf] Error 1
```

It looks like it might be from whenever binutils was last updated.
