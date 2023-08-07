From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 21:50:16 +0000
Message-ID: <247490.rc1286411989@nixpkgs.nixlore.dev>
In-Reply-To: <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev> <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#discussion_r1286411989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -189,11 +189,11 @@ rec {
> [...]
>    arm-embedded = {
> -    config = "arm-none-eabi";
> +    config = "arm-unknown-none-eabi";
>      libc = "newlib";
>    };
>    armhf-embedded = {
> -    config = "arm-none-eabihf";
> +    config = "arm-unknown-none-eabihf";

```suggestion
    config = "arm-none-eabihf";
    libc = "newlib";
  };
  armhf-embedded-canonical = {
    config = "arm-unknown-none-eabihf";
    libc = "newlib";
  };
```
