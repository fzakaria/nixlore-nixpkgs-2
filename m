From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ibis-framework: add extras-require to passthru
Date: Tue, 10 May 2022 13:10:27 +0000
Message-ID: <171375.rc869216429@nixpkgs.nixlore.dev>
In-Reply-To: <171375.rc868581044@nixpkgs.nixlore.dev>
References: <171375@nixpkgs.nixlore.dev> <171375.rc868581044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171375#discussion_r869216429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -136,12 +136,27 @@ buildPythonPackage rec {
> [...]
> +      extras-require = {
> +        clickhouse = [ clickhouse-cityhash clickhouse-driver lz4 ];
> +        dask = [ dask pyarrow ];
> +        datafusion = [ datafusion ];
> +        duckdb = [ duckdb duckdb-engine sqlalchemy ];
> +        geospatial = [ geoalchemy2 geopandas shapely ];
> +        mysql = [ pymysql sqlalchemy ];
> +        pandas = [ ];

I can't find it in https://github.com/ibis-project/ibis/blob/3.0.2/setup.py#L68-L134 . Am I looking at the right repo?
