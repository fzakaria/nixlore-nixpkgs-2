From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.terminology: 1.9.0 -> 1.10.0
Date: Tue, 19 Oct 2021 15:40:38 +0000
Message-ID: <141503.rc732003201@nixpkgs.nixlore.dev>
In-Reply-To: <141503.patch.e6c0a46aa8e2@nixpkgs.nixlore.dev>
References: <141503@nixpkgs.nixlore.dev> <141503.patch.e6c0a46aa8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141503#discussion_r732003201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/enlightenment/terminology/default.nix b/pkgs/desktops/enlightenment/terminology/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "terminology";
> -  version = "1.9.0";
> +  version = "1.10.0";
>  
>    src = fetchurl {
>      url = "http://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";

Please use https.
