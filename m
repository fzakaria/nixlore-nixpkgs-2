From: "vrmiguel" <vrmiguel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_embedding: init at 0.3.1
Date: Wed, 02 Aug 2023 22:49:38 +0000
Message-ID: <243216.rc1282484351@nixpkgs.nixlore.dev>
In-Reply-To: <243216.patch.2d69565fa8c1@nixpkgs.nixlore.dev>
References: <243216@nixpkgs.nixlore.dev> <243216.patch.2d69565fa8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243216#discussion_r1282484351
X-GitHub-Login: vrmiguel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_embedding.nix b/pkgs/servers/sql/postgresql/ext/pg_embedding.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "PostgreSQL extension implementing the HNSW algorithm for vector similarity search";
> +    homepage = "https://github.com/neondatabase/pg_embedding";
> +    maintainers = with maintainers; [ ivan ];
> +    platforms = postgresql.meta.platforms;
> +    license = licenses.postgresql;

It doesn't seem like `pg_embedding` is still PostgreSQL-licensed.

The `LICENSE` file has been removed
