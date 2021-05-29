From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 29 May 2021 22:06:51 +0000
Message-ID: <124055.rc641988965@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637744319@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637744319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641988965
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +    ];
> +
> +    services.postgresql = mkIf cfg.database.postgres.setup {
> +      enable = true;
> +    };
> +
> +    services.clickhouse = mkIf cfg.database.clickhouse.setup {
> +      enable = true;

I really don't know, we can probably leave it as is for now.
