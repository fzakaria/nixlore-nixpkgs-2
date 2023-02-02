From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-jet: init at 2.9.0
Date: Thu, 02 Feb 2023 14:55:18 +0000
Message-ID: <211425.rc1094639155@nixpkgs.nixlore.dev>
In-Reply-To: <211425.patch.9d27ddc95c12@nixpkgs.nixlore.dev>
References: <211425@nixpkgs.nixlore.dev> <211425.patch.9d27ddc95c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211425#discussion_r1094639155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-jet/default.nix b/pkgs/development/tools/go-jet/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-1kJaBLZIunexjxjOy55Nw0WMEhrSu+ptMbWVOJ1e5iA=";
> +  };
> +
> +  vendorSha256 = "sha256-mhH9P3waINZhP+jNg3zKlssIL1ZO5xOBHp19Bzq/pSQ=";
> +
> +  subPackages = [ "cmd/jet" ];
> +
> +  tags = ["mysql" "golang" "postgres" "sql" "database" "code-generator" "sqlite" "postgresql" "mariadb" "sql-query" "codegenerator" "typesafe" "sql-builder" "datamapper" "code-completion" "sql-queries" "cockroachdb" "sql-query-builder" "sqlbuilder" "typesafety" ];

```suggestion
  tags = [
    "mysql"
    "golang"
    "postgres"
    "sql"
    "database"
    "code-generator"
    "sqlite"
    "postgresql"
    "mariadb"
    "sql-query"
    "codegenerator"
    "typesafe"
    "sql-builder"
    "datamapper"
    "code-completion"
    "sql-queries"
    "cockroachdb"
    "sql-query-builder"
    "sqlbuilder"
    typesafety"
  ];
```

we don't really have a line length but thats a bit long
