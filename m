From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sat, 03 Sep 2022 22:59:59 +0000
Message-ID: <189635.rc962210297@nixpkgs.nixlore.dev>
In-Reply-To: <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev> <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#discussion_r962210297
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -0,0 +1,315 @@
> [...]
> +        "pm.max_children" = 32;
> +        "pm.start_servers" = 2;
> +        "pm.min_spare_servers" = 2;
> +        "pm.max_spare_servers" = 4;
> +        "pm.max_requests" = 500;
> +      };
> +      description = lib.mdDoc ''
> +        Options for the Dolibarr PHP pool. See the documentation on `php-fpm.conf`

Could create link to https://www.php.net/manual/en/install.fpm.configuration.php.
