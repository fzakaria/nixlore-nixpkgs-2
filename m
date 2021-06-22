From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drogon: add options for optional dependencies
Date: Tue, 22 Jun 2021 15:59:26 +0000
Message-ID: <127604.rc656365066@nixpkgs.nixlore.dev>
In-Reply-To: <127604.rc655974192@nixpkgs.nixlore.dev>
References: <127604@nixpkgs.nixlore.dev> <127604.rc655974192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127604#discussion_r656365066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/drogon/default.nix b/pkgs/development/libraries/drogon/default.nix
> @@ -1,4 +1,12 @@
> [...]
> +# miscellaneous
> +brotliSupport ? true, brotli,
> +c-aresSupport ? true, c-ares,
> +# databases
> +sqliteSupport ? true, sqlite,
> +postgresSupport ? false, postgresql,
> +redisSupport ? false, hiredis,
> +mysqlSupport ? false, libmysqlclient, mariadb }:

Exactly. This is also the problem if most people need support for a backend. They then need to build the package.
