From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Thu, 28 Jul 2022 19:43:51 +0000
Message-ID: <182807.rc932608804@nixpkgs.nixlore.dev>
In-Reply-To: <182807.patch.45d5fbb11755@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.patch.45d5fbb11755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r932608804
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -22,12 +22,10 @@ rec {
> [...]
> -    config = "powerpc64-unknown-linux-gnu";
> -    gcc = { abi = "elfv2"; }; # for gcc configuration
> +    config = "powerpc64-unknown-linux-gnuabielfv2";
>    };
>    ppc64-musl = {
> -    config = "powerpc64-unknown-linux-musl";
> -    gcc = { abi = "elfv2"; }; # for gcc configuration
> +    config = "powerpc64-unknown-linux-muslabielfv2";

```suggestion
    config = "powerpc64-unknown-linux-musl";
    gcc = { abi = "elfv2"; }; # for gcc configuration
```
