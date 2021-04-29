From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix grab-site and python3Packages.lmdb
Date: Thu, 29 Apr 2021 23:57:02 +0000
Message-ID: <120785.rc623499723@nixpkgs.nixlore.dev>
In-Reply-To: <120785.rc621082090@nixpkgs.nixlore.dev>
References: <120785@nixpkgs.nixlore.dev> <120785.rc621082090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120785#discussion_r623499723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lmdb/default.nix b/pkgs/development/libraries/lmdb/default.nix
> @@ -2,12 +2,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "lmdb";
> -  version = "0.9.28";
> +  version = "0.9.29";
>  
>    src = fetchgit {

Also please update the homepage to https://symas.com/lmdb/technical/
