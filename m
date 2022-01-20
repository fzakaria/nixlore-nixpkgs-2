From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Thu, 20 Jan 2022 20:53:12 +0000
Message-ID: <155669.rc789142048@nixpkgs.nixlore.dev>
In-Reply-To: <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev> <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#discussion_r789142048
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -35,6 +36,9 @@ let
>    inherit (lib.types)
>      mkOptionType
>      ;
> +  inherit (lib.lists)
> +    last
> +    ;

```suggestion
```
no longer used.
