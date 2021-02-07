From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: build with cmake and fix license
Date: Sun, 07 Feb 2021 16:13:58 +0000
Message-ID: <112307.rc571640652@nixpkgs.nixlore.dev>
In-Reply-To: <112307.patch.4847165a2d12@nixpkgs.nixlore.dev>
References: <112307@nixpkgs.nixlore.dev> <112307.patch.4847165a2d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112307#discussion_r571640652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -27,20 +17,33 @@ stdenv.mkDerivation {
> [...]
>  
> -  enableParallelBuilding = true;
> -
>    meta = with lib; {
>      description = "A C++ cross-platform lightweight GUI library";
>      homepage = "https://www.fltk.org";
>      platforms = platforms.linux ++ platforms.darwin;
>      license = licenses.gpl2;

gpl2Only or gpl2Plus?
