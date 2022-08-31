From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Wed, 31 Aug 2022 13:36:18 +0000
Message-ID: <181478.rc959596358@nixpkgs.nixlore.dev>
In-Reply-To: <181478.patch.7d13ed1a873a@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev> <181478.patch.7d13ed1a873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#discussion_r959596358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -398,52 +406,40 @@ in
> [...]
>  
>        recommendedProxySettings = mkOption {
>          default = false;
>          type = types.bool;
> -        description = lib.mdDoc ''
> -          Whether to enable recommended proxy settings if a vhost does not specify the option manually.
> -        '';
> +        description = lib.mdDoc "Enable recommended proxy settings if a vhost does not specify the option manually.";

Shouldn't the if part also be on the other recommended settings or is that special to proxy settings?
