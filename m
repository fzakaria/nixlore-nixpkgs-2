From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpexs: rename to jpexs-ffdec
Date: Fri, 27 Nov 2020 21:58:39 +0000
Message-ID: <100165.rc531794682@nixpkgs.nixlore.dev>
In-Reply-To: <100165.patch.cd89d287b9da@nixpkgs.nixlore.dev>
References: <100165@nixpkgs.nixlore.dev> <100165.patch.cd89d287b9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100165#discussion_r531794682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jpexs-ffdec/default.nix b/pkgs/development/tools/jpexs-ffdec/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchzip, makeWrapper, makeDesktopItem, jdk8 }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "jpexs";
> +  pname = "jpexs-ffdec";

Why not ffdec?

and please add an alias that throws an error with the new package name.
