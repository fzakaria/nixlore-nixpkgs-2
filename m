From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloud-sql-proxy: 1.31.2 -> 2.6.0
Date: Thu, 27 Jul 2023 16:30:39 +0000
Message-ID: <243947.rc1276540085@nixpkgs.nixlore.dev>
In-Reply-To: <243947.patch.ffb261fdb7f0@nixpkgs.nixlore.dev>
References: <243947@nixpkgs.nixlore.dev> <243947.patch.ffb261fdb7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243947#discussion_r1276540085
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -86,6 +86,8 @@
>  
>  - `services.outline.sequelizeArguments` has been removed, as `outline` no longer executes database migrations via the `sequelize` cli.
>  
> +- The binary of the package `cloud-sql-proxy` has changed from `cloud_sql_proxy` to `cloud-sql-proxy`.

At first this felt a bit small for a rl entry but we already have a precedent  in rl-2111.section.md at line 418 so I guess it's fine.
