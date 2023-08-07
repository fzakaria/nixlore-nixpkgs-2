From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 21:52:13 +0000
Message-ID: <247490.rc1286413109@nixpkgs.nixlore.dev>
In-Reply-To: <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev> <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#discussion_r1286413109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -204,22 +204,22 @@ rec {
> [...]
> -    config = "aarch64_be-none-elf";
> +    config = "aarch64_be-unknown-none-elf";
>      libc = "newlib";
>    };
>  
>    ppc-embedded = {
> -    config = "powerpc-none-eabi";
> +    config = "powerpc-unknown-none-eabi";

```suggestion
    config = "powerpc-none-elf";
    libc = "newlib";
  };
  ppc-embedded-canonical = {
    config = "powerpc-unknown-none-elf";
    libc = "newlib";
  };
```
