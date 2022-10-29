From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Sat, 29 Oct 2022 23:25:13 +0000
Message-ID: <179406.c1296018850@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1296018850
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Think we'll also need to disable `test_ogr_parquet_write_crs_without_id_in_datum_ensemble_members` when proj < 8.0, as is used for `mapnik`.

`mapnik` builds fine for me.
