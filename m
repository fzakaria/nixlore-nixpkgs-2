From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: 3.3.0 -> 4.1.0
Date: Mon, 14 Jun 2021 11:59:40 +0000
Message-ID: <126799.rc650882896@nixpkgs.nixlore.dev>
In-Reply-To: <126799.patch.7bee527fcef8@nixpkgs.nixlore.dev>
References: <126799@nixpkgs.nixlore.dev> <126799.patch.7bee527fcef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126799#discussion_r650882896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
> @@ -1,12 +1,12 @@
>  { stdenv, fetchurl, buildPackages }:
>  
> -let version = "3.3.0";
> -in stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

👍🏼
