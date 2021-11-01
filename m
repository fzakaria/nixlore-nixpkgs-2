From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Mon, 01 Nov 2021 00:38:27 +0000
Message-ID: <143345.rc739901147@nixpkgs.nixlore.dev>
In-Reply-To: <143345.rc739885353@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev> <143345.rc739885353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345#discussion_r739901147
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -5,43 +5,35 @@
> [...]
> -    # trying to create it. The creation attempt would always require super-user privileges
> -    # and since 3.6 this isn't the case anymore.
> -    patches = [
> -      ./ecto_sql-fix.patch
> -      ./plausible-Bump-clickhouse_ecto-dependency-to-be-compatible-with-ecto-3.6.patch
> -    ];
> +    sha256 = "sha256-ZQfrTxsLzCWFf3vabOk0vyHWZLw69GJovm3vR+7UbMY=";
>    };

Just updated the script to make sure it works with the new version.
