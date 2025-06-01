From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig` cross-compilation fails: zig0: command not found
Date: Sun, 01 Jun 2025 20:00:57 +0000
Message-ID: <224266.c2927802340@nixpkgs.nixlore.dev>
In-Reply-To: <224266@nixpkgs.nixlore.dev>
References: <224266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224266#issuecomment-2927802340
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried RISC-V cross from aarch64 and noticed this:
```
zig-wasm2c: ELF 64-bit LSB executable, UCB RISC-V, RVC, double-float ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/19bd17kc76q5kgh6av4ww8v9hp6aq6ry-glibc-riscv64-unknown-linux-gnu-2.40-66/lib/ld-linux-riscv64-lp64d.so.1, for GNU/Linux 4.15.0, not stripped
```
It seems Zig isn't built for doing cross like this.
