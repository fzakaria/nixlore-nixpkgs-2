From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Sun, 28 Mar 2021 20:02:19 +0000
Message-ID: <99063.rc602925186@nixpkgs.nixlore.dev>
In-Reply-To: <99063.r622777971@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.r622777971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r602925186
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/genomicsqlite/default.nix b/pkgs/development/libraries/genomicsqlite/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchFromGitHub, cmake, sqlite, zstd, htslib, sqlitecpp }:
> +
> +let
> +  sqlite_zstd_vfs = fetchFromGitHub {
> +    owner = "mlin";
> +    repo = "sqlite_zstd_vfs";
> +    rev = "dadf93e";

```suggestion
    # This is decided according to the tag used for example here:
    # https://github.com/mlin/GenomicSQLite/blob/v0.8.0/CMakeLists.txt#L21
    rev = "dadf93e";
```
