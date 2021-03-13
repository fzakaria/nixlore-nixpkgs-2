From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Sat, 13 Mar 2021 23:58:58 +0000
Message-ID: <116050.rc593817502@nixpkgs.nixlore.dev>
In-Reply-To: <116050.rc593817276@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev> <116050.rc593817276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#discussion_r593817502
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/dconf-editor/default.nix b/pkgs/desktops/gnome-3/core/dconf-editor/default.nix
> @@ -1,15 +1,13 @@
> [...]
>  
> -let
> +stdenv.mkDerivation rec {
>    pname = "dconf-editor";
> -  version = "3.38.0";
> -in stdenv.mkDerivation rec {
> -  name = "${pname}-${version}";
> +  version = "3.38.";

Whoops, broke it when cleaning up based on the previous comments. Sorry, fixed it!
