From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: add config option for multiple configurations
Date: Wed, 18 Aug 2021 23:15:53 +0000
Message-ID: <134384.rc691665876@nixpkgs.nixlore.dev>
In-Reply-To: <134384.rc691622076@nixpkgs.nixlore.dev>
References: <134384@nixpkgs.nixlore.dev> <134384.rc691622076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134384#discussion_r691665876
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -68,6 +73,31 @@ in
>        '';
>      };
>  
> +    configs = mkOption {
> +      type = types.attrsOf types.str;

I didn't think there would be the need for merging between different configs, but this is a good point.
