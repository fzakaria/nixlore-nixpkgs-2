From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gemstash: init module
Date: Wed, 31 Aug 2022 01:57:34 +0000
Message-ID: <186076.rc959071713@nixpkgs.nixlore.dev>
In-Reply-To: <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
References: <186076@nixpkgs.nixlore.dev> <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186076#discussion_r959071713
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/gemstash.nix b/nixos/modules/services/development/gemstash.nix
> @@ -0,0 +1,94 @@
> [...]
> +            type = types.nullOr (types.enum [ "sqlite3" "postgres" "mysql" "mysql2" ]);
> +            default = null;
> +            description = "Which database type to use. For choices other than sqlite3, the dbUrl has to be specified as well.";
> +          };
> +          db_url = mkOption {
> +            type = types.nullOr types.str;
> +            default = null;
> +            description = "The database to connect to when using postgres, mysql, or mysql2";

Please leave a trailing period.
