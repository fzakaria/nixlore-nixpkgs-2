From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sat, 03 Sep 2022 23:01:25 +0000
Message-ID: <189635.rc962210386@nixpkgs.nixlore.dev>
In-Reply-To: <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev> <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#discussion_r962210386
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -0,0 +1,315 @@
> [...]
> +    force_install_distrib = "nixos";
> +    force_install_type = "mysqli";
> +    force_install_dbserver = cfg.database.host;
> +    force_install_port = toString cfg.database.port;
> +    force_install_database = cfg.database.name;
> +    force_install_databaselogin = cfg.database.user;
> +
> +    force_install_mainforcehttps = false; # TODO: true

Infer from `nginx` configuration?
