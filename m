From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 21:49:55 +0000
Message-ID: <247490.rc1286411785@nixpkgs.nixlore.dev>
In-Reply-To: <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev> <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#discussion_r1286411785
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -189,11 +189,11 @@ rec {
>    };
>  
>    arm-embedded = {
> -    config = "arm-none-eabi";
> +    config = "arm-unknown-none-eabi";

```suggestion
    config = "arm-none-elf";
    libc = "newlib";
  };
  arm-embedded-canonical = {
    config = "arm-unknown-none-elf";
    libc = "newlib";
  };
```
