From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options for swap discarding (TRIM)
Date: Sat, 06 Feb 2021 14:47:52 +0000
Message-ID: <108948.rc571444010@nixpkgs.nixlore.dev>
In-Reply-To: <108948.rc556822389@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev> <108948.rc556822389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948#discussion_r571444010
X-GitHub-Login: viric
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

hm I'm not sure how. Any suggestion?
