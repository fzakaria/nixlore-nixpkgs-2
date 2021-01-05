From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmodeler: 0.9.2 -> 0.9.3
Date: Tue, 05 Jan 2021 11:51:05 +0000
Message-ID: <108463.rc551885039@nixpkgs.nixlore.dev>
In-Reply-To: <108463.patch.44d18368d1f4@nixpkgs.nixlore.dev>
References: <108463@nixpkgs.nixlore.dev> <108463.patch.44d18368d1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108463#discussion_r551885039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pgmodeler/default.nix b/pkgs/applications/misc/pgmodeler/default.nix
> @@ -23,7 +30,6 @@ mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "A database modeling tool for PostgreSQL";
> -    longDescription = ''pgModeler (PostgreSQL Database Modeler) is an open source database modeling tool designed for PostgreSQL.'';

Why did you remove the long description?
