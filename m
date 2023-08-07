From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqld: init at 0.17.2
Date: Mon, 07 Aug 2023 13:56:01 +0000
Message-ID: <246426.rc1285903119@nixpkgs.nixlore.dev>
In-Reply-To: <246426.patch.4650390d63ac@nixpkgs.nixlore.dev>
References: <246426@nixpkgs.nixlore.dev> <246426.patch.4650390d63ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246426#discussion_r1285903119
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/sqld/default.nix b/pkgs/servers/sql/sqld/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  env.ZSTD_SYS_USE_PKG_CONFIG = true;
> +
> +  # requires a complex setup with podman for the end-to-end tests
> +  doCheck = false;
> +
> +  meta = with lib; {

Just like in other reviews, `with lib;` can be removed here.
