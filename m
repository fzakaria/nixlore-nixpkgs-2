From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add discardPolicy option
Date: Sun, 02 May 2021 22:04:12 +0000
Message-ID: <107728.rc624786986@nixpkgs.nixlore.dev>
In-Reply-To: <107728.patch.b922fa959b06@nixpkgs.nixlore.dev>
References: <107728@nixpkgs.nixlore.dev> <107728.patch.b922fa959b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107728#discussion_r624786986
X-GitHub-Login: futile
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
> +        Specify the discard policy for the swap device. Can be one of "ones", "pages" or "both".

typo "ones" -> "once" I think
