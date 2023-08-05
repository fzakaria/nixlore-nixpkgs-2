From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: improve documentation
Date: Sat, 05 Aug 2023 21:40:17 +0000
Message-ID: <247384.rc1285126513@nixpkgs.nixlore.dev>
In-Reply-To: <247384.patch.c7a9f7c13206@nixpkgs.nixlore.dev>
References: <247384@nixpkgs.nixlore.dev> <247384.patch.c7a9f7c13206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247384#discussion_r1285126513
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -357,9 +365,10 @@ in {
>            else "localhost";
>          defaultText = "localhost";
>          description = lib.mdDoc ''
> -          Database host or socket path. Defaults to the correct unix socket
> -          instead if `services.nextcloud.database.createLocally` is true and
> -          `services.nextcloud.config.dbtype` is either `pgsql` or `mysql`.
> +          Database host or socket path.
> +          If `services.nextcloud.database.createLocally` is true and

I guess it might also be nice to reference options via like `[](#opt-services.nextcloud.database.createLocally)` then you can directly jump to the option in the manual.
