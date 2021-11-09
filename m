From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.peewee: 3.14.4 -> 3.14.8
Date: Tue, 09 Nov 2021 10:23:00 +0000
Message-ID: <145179.rc745477787@nixpkgs.nixlore.dev>
In-Reply-To: <145179.patch.95b2f5d40b25@nixpkgs.nixlore.dev>
References: <145179@nixpkgs.nixlore.dev> <145179.patch.95b2f5d40b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145179#discussion_r745477787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peewee/default.nix b/pkgs/development/python-modules/peewee/default.nix
> @@ -1,50 +1,58 @@
> [...]
>    ];
>  
>    propagatedBuildInputs = [
> -    apsw # sqlite performance improvement
> +    apsw
>    ] ++ (lib.optional withPostgres psycopg2)
> -    ++ (lib.optional withMysql mysql-connector);
> +  ++ (lib.optional withMysql mysql-connector);

```suggestion
  ++ lib.optional withMysql mysql-connector;
```
