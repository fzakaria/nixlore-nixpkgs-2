From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add discardPolicy option
Date: Mon, 17 May 2021 16:32:33 +0000
Message-ID: <107728.rc633684398@nixpkgs.nixlore.dev>
In-Reply-To: <107728.rc633361476@nixpkgs.nixlore.dev>
References: <107728@nixpkgs.nixlore.dev> <107728.rc633361476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107728#discussion_r633684398
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -114,6 +114,19 @@ let
> [...]
>        };
>  
> +      discardPolicy = mkOption {
> +        default = null;
> +        example = "once";
> +        type = types.nullOr (types.enum ["once" "pages" "both" ]);
> +        description = ''
> +        Specify the discard policy for the swap device. Can be one of "once", "pages" or "both".

Makes sense, thank you
