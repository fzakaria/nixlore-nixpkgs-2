From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enrich PostgreSQL ensure users and databases support
Date: Sat, 18 Feb 2023 19:01:59 +0000
Message-ID: <203474.rc1111091022@nixpkgs.nixlore.dev>
In-Reply-To: <203474.patch.8b3dfe7e4211@nixpkgs.nixlore.dev>
References: <203474@nixpkgs.nixlore.dev> <203474.patch.8b3dfe7e4211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203474#discussion_r1111091022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -123,7 +123,88 @@ in
> [...]
> +                description = lib.mdDoc ''
> +                  Character classification to use for the new database.
> +                '';
> +              };
> +
> +              allowConnections = mkOption {
> +                type = types.nullOr types.bool;
> +                default = null;

I think I reasonable default would be true
