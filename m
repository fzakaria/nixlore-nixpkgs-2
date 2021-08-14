From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlog: 2.0.20 -> 2.0.23
Date: Sat, 14 Aug 2021 23:54:09 +0000
Message-ID: <133910.rc689005987@nixpkgs.nixlore.dev>
In-Reply-To: <133910.patch.94f1a5d95093@nixpkgs.nixlore.dev>
References: <133910@nixpkgs.nixlore.dev> <133910.patch.94f1a5d95093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133910#discussion_r689005987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/xlog/default.nix b/pkgs/applications/radio/xlog/default.nix
> @@ -1,11 +1,11 @@
>  { lib, stdenv, fetchurl, glib, gtk2, pkg-config, hamlib }:
>  stdenv.mkDerivation rec {
>    pname = "xlog";
> -  version = "2.0.20";
> +  version = "2.0.23";
>  
>    src = fetchurl {
>      url = "https://download.savannah.gnu.org/releases/xlog/${pname}-${version}.tar.gz";

This should be in the mirror style.
