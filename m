From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colormake: use fetchFromGitHub
Date: Fri, 29 May 2020 22:13:52 +0000
Message-ID: <89137.rc432762939@nixpkgs.nixlore.dev>
In-Reply-To: <89137.patch.a25bdf17421c@nixpkgs.nixlore.dev>
References: <89137@nixpkgs.nixlore.dev> <89137.patch.a25bdf17421c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89137#discussion_r432762939
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/colormake/default.nix b/pkgs/development/tools/build-managers/colormake/default.nix
> @@ -17,9 +18,9 @@ stdenv.mkDerivation {
>      cp -fa colormake.pl colormake colormake-short clmake clmake-short $out/bin
>    '';
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "Simple wrapper around make to colorize the output";

Maybe put a homepage in at the same time? also seems to be missing a maintainer. otherwise looks good
