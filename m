From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sun, 28 Mar 2021 12:23:35 +0000
Message-ID: <116826.rc602872808@nixpkgs.nixlore.dev>
In-Reply-To: <116826.rc602642639@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.rc602642639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602872808
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -18,7 +21,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  buildInputs = [ perl ] ++ lib.optional (!stdenv.isDarwin) alsaLib;
> +  buildInputs = [ perl ] ++ lib.optional (!stdenv.isDarwin) alsaLib

mpg123 changes removed.
