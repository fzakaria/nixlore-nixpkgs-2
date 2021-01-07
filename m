From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift-plasma-applet: add patch for compatibility with redshift 1.12 update
Date: Thu, 07 Jan 2021 16:38:33 +0000
Message-ID: <101471.rc553443633@nixpkgs.nixlore.dev>
In-Reply-To: <101471.patch.d274ef1aa4d5@nixpkgs.nixlore.dev>
References: <101471@nixpkgs.nixlore.dev> <101471.patch.d274ef1aa4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101471#discussion_r553443633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift-plasma-applet/default.nix b/pkgs/applications/misc/redshift-plasma-applet/default.nix
> @@ -13,6 +13,13 @@ stdenv.mkDerivation {
>      sha256 = "122nnbafa596rxdxlfshxk45lzch8c9342bzj7kzrsjkjg0xr9pq";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://invent.kde.org/plasma/plasma-redshift-control/-/commit/898c3a4cfc6c317915f1e664078d8606497c4049.patch";

Please add a comment why we need this.
