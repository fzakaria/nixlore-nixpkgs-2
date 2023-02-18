From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enrich PostgreSQL ensure users and databases support
Date: Sat, 18 Feb 2023 19:01:27 +0000
Message-ID: <203474.rc1111090604@nixpkgs.nixlore.dev>
In-Reply-To: <203474.patch.8b3dfe7e4211@nixpkgs.nixlore.dev>
References: <203474@nixpkgs.nixlore.dev> <203474.patch.8b3dfe7e4211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203474#discussion_r1111090604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -123,7 +123,88 @@ in
> [...]
> +                  The number of connections that are allowed to the new
> +                  database. The value `null` indicates no limit.
> +                '';
> +              };
> +
> +              isTemplate = mkOption {
> +                type = types.nullOr types.bool;
> +                default = null;

Why not default to false here?
