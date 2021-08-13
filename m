From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make serverNamesHash{Bucket,Max}Size configurable
Date: Fri, 13 Aug 2021 15:12:12 +0000
Message-ID: <133585.rc688589471@nixpkgs.nixlore.dev>
In-Reply-To: <133585.patch.934698a378d5@nixpkgs.nixlore.dev>
References: <133585@nixpkgs.nixlore.dev> <133585.patch.934698a378d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133585#discussion_r688589471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -643,6 +651,23 @@ in
> [...]
>  
> +      serverNamesHashBucketSize = mkOption {
> +        type = types.nullOr types.ints.positive;
> +        default = null;
> +        description = ''
> +            Sets the bucket size for the server names hash tables. Default
> +            value depends on the processor’s cache line size.
> +          '';

That is intended with 4 spaces, in nixpkgs we use 2.
