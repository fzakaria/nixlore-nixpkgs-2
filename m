From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: build with cmake and fix license
Date: Mon, 08 Feb 2021 02:01:39 +0000
Message-ID: <112307.rc571742298@nixpkgs.nixlore.dev>
In-Reply-To: <112307.rc571640652@nixpkgs.nixlore.dev>
References: <112307@nixpkgs.nixlore.dev> <112307.rc571640652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112307#discussion_r571742298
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

Same package is topic enough for me and doing a PR just to update a license is pretty minor. Also in the time you discussed with me would have been enough to update the license.
