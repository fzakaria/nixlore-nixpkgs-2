From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Wed, 12 Apr 2023 16:47:00 +0000
Message-ID: <206179.rc1164394206@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1051490397@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1051490397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1164394206
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -303,6 +289,46 @@ in
> [...]
> +                type = types.str;
> +                default = "localhost";
> +                description = lib.mdDoc "Domain name of your server.";
> +              };
> +
> +              ROOT_URL = mkOption {
> +                type = types.str;
> +                default = "http://${cfg.settings.server.DOMAIN}:${toString cfg.settings.server.HTTP_PORT}/";

Any further comment related to this @SuperSandro2000?  
This is the last unresolved thread.
