From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pgvector: init at 0.1.8
Date: Thu, 29 Jun 2023 13:36:50 +0000
Message-ID: <240361.rc1246633478@nixpkgs.nixlore.dev>
In-Reply-To: <240361.rc1246456708@nixpkgs.nixlore.dev>
References: <240361@nixpkgs.nixlore.dev> <240361.rc1246456708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240361#discussion_r1246633478
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeCheckInputs = [
> +    asyncpg
> +    django
> +    (postgresql.withPackages (p: with p; [ pgvector ]))
> +    postgresqlTestHook
> +    psycopg
> +    psycopg2
> +    pytestCheckHook

Good catch!
I added it.
