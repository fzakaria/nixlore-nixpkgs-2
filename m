From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 21:48:50 +0000
Message-ID: <247490.rc1286411171@nixpkgs.nixlore.dev>
In-Reply-To: <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev> <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#discussion_r1286411171
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -124,22 +124,22 @@ rec {
> [...]
> -    config = "riscv32-none-elf";
> +    config = "riscv32-unknown-none-elf";
>      libc = "newlib";
>    };
>  
>    mips64-embedded = {
> -    config = "mips64-none-elf";
> +    config = "mips64-unknown-none-elf";

```suggestion
    config = "mips64-none-elf";
    libc = "newlib";
  };
  mips64-embedded-canonical = {
    config = "mips64-unknown-none-elf";
    libc = "newlib";
  };
```
