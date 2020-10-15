From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix broken desktop files and mark packages as broken
Date: Thu, 15 Oct 2020 04:58:44 +0000
Message-ID: <100532.rc505164275@nixpkgs.nixlore.dev>
In-Reply-To: <100532.patch.e14a3598962d@nixpkgs.nixlore.dev>
References: <100532@nixpkgs.nixlore.dev> <100532.patch.e14a3598962d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100532#discussion_r505164275
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage.nix b/pkgs/applications/science/math/sage/sage.nix
> @@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    meta = with stdenv.lib; {
> +    broken = true;

Please do not mark Softmaker Office or FreeOffice broken. Hash mismatches occur every time upstream updates SoftMaker/FreeOffice (because they replace old versions), but this is usually fixed in a few days at most.
