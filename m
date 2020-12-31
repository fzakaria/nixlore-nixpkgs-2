From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: 0.43.0 -> 0.46.1
Date: Thu, 31 Dec 2020 03:27:00 +0000
Message-ID: <108016.rc550386517@nixpkgs.nixlore.dev>
In-Reply-To: <108016.patch.7002108e07d5@nixpkgs.nixlore.dev>
References: <108016@nixpkgs.nixlore.dev> <108016.patch.7002108e07d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108016#discussion_r550386517
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -36,23 +36,23 @@ let
> [...]
>  
> -    meta = with stdenv.lib; {
> +    meta = with lib; {
>        description = "A build tool to run Flutter applications on desktop";
>        homepage = "https://github.com/go-flutter-desktop/hover";
>        license = licenses.bsd3;
> -      platforms = platforms.linux ++ platforms.darwin;
> +      platforms = platforms.linux;

As it current is, it doesn't work in macOS (i.e.: depends on X11).
