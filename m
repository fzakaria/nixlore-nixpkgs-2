From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drogon: add options for optional dependencies
Date: Mon, 21 Jun 2021 14:58:39 +0000
Message-ID: <127604.rc655454414@nixpkgs.nixlore.dev>
In-Reply-To: <127604.rc655193214@nixpkgs.nixlore.dev>
References: <127604@nixpkgs.nixlore.dev> <127604.rc655193214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127604#discussion_r655454414
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/drogon/default.nix b/pkgs/development/libraries/drogon/default.nix
> @@ -1,4 +1,12 @@
> [...]
> +# miscellaneous
> +brotliSupport ? false, brotli,
> +c-aresSupport ? false, c-ares,
> +# databases
> +sqliteSupport ? false, sqlite,
> +postgresSupport ? false, postgresql,
> +redisSupport ? false, hiredis,
> +mysqlSupport ? false, libmysqlclient, mariadb }:

Yeah I think those are reasonable defaults.
