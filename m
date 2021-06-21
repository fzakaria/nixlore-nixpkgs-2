From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2pgsql: 1.4.2 -> 1.5.0
Date: Mon, 21 Jun 2021 20:23:09 +0000
Message-ID: <127701.rc655679515@nixpkgs.nixlore.dev>
In-Reply-To: <127701.patch.c0eaccb78599@nixpkgs.nixlore.dev>
References: <127701@nixpkgs.nixlore.dev> <127701.patch.c0eaccb78599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127701#discussion_r655679515
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osm2pgsql/default.nix b/pkgs/tools/misc/osm2pgsql/default.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "OpenStreetMap data to PostgreSQL converter";
>      homepage = "https://osm2pgsql.org";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus;

:+1: In accordance with [the license statement of upstream's README](https://github.com/openstreetmap/osm2pgsql/tree/52b68715ed06d84a381d638df208d596173482e5#license).
