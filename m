From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 26 Aug 2022 13:13:44 +0000
Message-ID: <188002.rc956030247@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc955863905@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc955863905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r956030247
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -140,6 +140,50 @@ let
> [...]
>  
> +      ${optionalString (cfg.recommendedBrotliSettings) ''
> +        brotli on;
> +        brotli_static on;
> +        brotli_comp_level 5;
> +        brotli_window 512k;
> +        brotli_min_length 256;
> +        brotli_types

Added comment.
