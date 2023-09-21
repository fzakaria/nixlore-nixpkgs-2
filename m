From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.0_=E2=86=92_1.9.2?=
Date: Thu, 21 Sep 2023 21:32:51 +0000
Message-ID: <256375.rc1333624557@nixpkgs.nixlore.dev>
In-Reply-To: <256375.patch.e2e53d45437d@nixpkgs.nixlore.dev>
References: <256375@nixpkgs.nixlore.dev> <256375.patch.e2e53d45437d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256375#discussion_r1333624557
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osm2pgsql/default.nix b/pkgs/tools/misc/osm2pgsql/default.nix
> @@ -21,13 +21,13 @@
> [...]
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "osm2pgsql";
> -  version = "1.9.0";
> +  version = "1.9.2";
>  
>    src = fetchFromGitHub {
> -    owner = "openstreetmap";
> +    owner = "osm2pgsql-dev";

Should osm2pgsql blog post [New Github Organisation](https://osm2pgsql.org/news/2023/09/20/new-github-organisation.html) maybe be mentioned in the commit message or at least in the PR description?
