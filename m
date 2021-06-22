From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drogon: add options for optional dependencies
Date: Tue, 22 Jun 2021 15:38:41 +0000
Message-ID: <127604.rc656345120@nixpkgs.nixlore.dev>
In-Reply-To: <127604.rc655974192@nixpkgs.nixlore.dev>
References: <127604@nixpkgs.nixlore.dev> <127604.rc655974192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127604#discussion_r656345120
X-GitHub-Login: urlordjames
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

Okay, I'll compromise here.  I don't see the harm in adding additional options though since (to my knowledge) hydra only caches the default options.
