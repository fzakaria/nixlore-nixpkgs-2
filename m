From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: init at 1.0.0-beta.8
Date: Tue, 15 Nov 2022 23:52:12 +0000
Message-ID: <201393.rc1023368844@nixpkgs.nixlore.dev>
In-Reply-To: <201393.patch.36d32ede45a1@nixpkgs.nixlore.dev>
References: <201393@nixpkgs.nixlore.dev> <201393.patch.36d32ede45a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201393#discussion_r1023368844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/surrealdb/default.nix b/pkgs/servers/nosql/surrealdb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-vaAfOsbIdQXpx7v4onXY1J8ANKCccVRuWxdvX5+f2no=";
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +
> +  ROCKSDB_INCLUDE_DIR="${rocksdb}/include";
> +  ROCKSDB_LIB_DIR="${rocksdb}/lib";

```suggestion
  ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
  ROCKSDB_LIB_DIR = "${rocksdb}/lib";
```
