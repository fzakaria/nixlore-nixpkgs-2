From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Sun, 30 Oct 2022 11:37:56 +0000
Message-ID: <186276.rc1008838382@nixpkgs.nixlore.dev>
In-Reply-To: <186276.rc957060488@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.rc957060488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r1008838382
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
> @@ -0,0 +1,41 @@
> [...]
> +, cargo-pgx
> +, postgresql
> +, stdenv
> +, nixosTests
> +}:
> +cargo-pgx.buildPgxExtension rec {
> +  inherit postgresql;
> +

`buildPgxExtension` expects an argument `postgresql`, which is used a lot in `buildPgxExtension`.
