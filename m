From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: 8.0.32 -> 8.0.33
Date: Mon, 24 Apr 2023 19:39:31 +0000
Message-ID: <226842.rc1175709074@nixpkgs.nixlore.dev>
In-Reply-To: <226842.patch.baf549a9a19d@nixpkgs.nixlore.dev>
References: <226842@nixpkgs.nixlore.dev> <226842.patch.baf549a9a19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226842#discussion_r1175709074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -108,14 +106,10 @@ stdenv.mkDerivation rec {
>      "-DWITH_LZ4=system"
>      "-DWITH_ZLIB=system"
>      "-DWITH_PROTOBUF=${protobuf}"
> -    "-DHAVE_V8=1"
> -    "-DV8_INCLUDE_DIR=${v8}/include"
> -    "-DV8_LIB_DIR=${v8}/lib"
> +    "-DHAVE_V8=0" # V8 10.x required.

Why not add v8 10.X instead of removing the feature?
