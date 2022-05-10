From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ibis-framework: add extras-require to passthru
Date: Tue, 10 May 2022 10:41:31 +0000
Message-ID: <171375.rc869087356@nixpkgs.nixlore.dev>
In-Reply-To: <171375.rc868581044@nixpkgs.nixlore.dev>
References: <171375@nixpkgs.nixlore.dev> <171375.rc868581044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171375#discussion_r869087356
X-GitHub-Login: cpcloud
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

It's a feature upstream and used in constructing the test backend list here.
