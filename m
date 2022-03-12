From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: init at 8.0.28
Date: Sat, 12 Mar 2022 21:07:58 +0000
Message-ID: <161342.rc825351055@nixpkgs.nixlore.dev>
In-Reply-To: <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
References: <161342@nixpkgs.nixlore.dev> <161342.patch.bdfa8c5bdfe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161342#discussion_r825351055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +  meta = with lib;
> +    {
> +      homepage = "https://dev.mysql.com/doc/mysql-shell/8.0/en/";
> +      description = "MySQL Shell is a new command line scriptable shell for MySQL. It supports JavaScript and Python.";
> +      license = licenses.gpl2;
> +      maintainers = with maintainers; [ aaronjheng ];
> +      mainProgram = "mysqlsh";
> +    };

```suggestion
  meta = with lib; {
    homepage = "https://dev.mysql.com/doc/mysql-shell/8.0/en/";
    description = "MySQL Shell is a new command line scriptable shell for MySQL. It supports JavaScript and Python.";
    license = licenses.gpl2;
    maintainers = with maintainers; [ aaronjheng ];
    mainProgram = "mysqlsh";
  };
```
