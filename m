From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options for swap discarding (TRIM)
Date: Wed, 13 Jan 2021 20:55:47 +0000
Message-ID: <108948.rc556822389@nixpkgs.nixlore.dev>
In-Reply-To: <108948.patch.403c61fc9dad@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev> <108948.patch.403c61fc9dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948#discussion_r556822389
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -124,6 +124,17 @@ let
> [...]
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Use swapon -d, and if randomEncryption, make the encrypted mapping
> +          with --allow-discards.
> +
> +          If you use encrypted.enable for this swap device, you should enable
> +          there encrypted.allowDiscards.

this could be done automatically, right ?
