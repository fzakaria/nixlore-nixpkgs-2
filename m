From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_relusage: init at 0.0.1
Date: Fri, 28 Oct 2022 08:40:20 +0000
Message-ID: <198073.rc1007809666@nixpkgs.nixlore.dev>
In-Reply-To: <198073.rc1006979927@nixpkgs.nixlore.dev>
References: <198073@nixpkgs.nixlore.dev> <198073.rc1006979927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198073#discussion_r1007809666
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_relusage.nix b/pkgs/servers/sql/postgresql/ext/pg_relusage.nix
> @@ -0,0 +1,29 @@
> [...]
> +    install -D -t $out/share/postgresql/extension *.sql
> +    install -D -t $out/share/postgresql/extension *.control
> +  '';
> +
> +  meta = with lib; {
> +    description = "pg_relusage extension for PostgreSQL: discover and log the relations used in your statements";
> +    homepage    = "https://github.com/adept/pg_relusage";
> +    maintainers = with maintainers; [ ggpeti ];

sure thing, I will stand in for you :)
