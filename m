From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.0_=E2=86=92_1.9.2?=
Date: Thu, 21 Sep 2023 21:35:53 +0000
Message-ID: <256375.rc1333626559@nixpkgs.nixlore.dev>
In-Reply-To: <256375.rc1333624557@nixpkgs.nixlore.dev>
References: <256375@nixpkgs.nixlore.dev> <256375.rc1333624557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256375#discussion_r1333626559
X-GitHub-Login: sikmir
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

Added to PR description
