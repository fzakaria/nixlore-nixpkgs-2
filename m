From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Thu, 01 Dec 2022 16:37:22 +0000
Message-ID: <203938.rc1037336283@nixpkgs.nixlore.dev>
In-Reply-To: <203938.rc1037320821@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.rc1037320821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1037336283
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -78,337 +72,328 @@ in
> [...]
> +            db_user = mkOption {
> +              type = types.nullOr types.str;
> +              default = null;
> +              example = "headscale";
> +              description = lib.mdDoc "Database user.";
> +            };
> +
> +            db_passwordFile = mkOption {

fixed
