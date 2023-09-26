From: "JamesofScout" <JamesofScout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ultrastardx: 2023.6.0 -> 2023.6.0
Date: Tue, 26 Sep 2023 14:40:07 +0000
Message-ID: <250959.rc1337328015@nixpkgs.nixlore.dev>
In-Reply-To: <250959.rc1332277645@nixpkgs.nixlore.dev>
References: <250959@nixpkgs.nixlore.dev> <250959.rc1332277645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250959#discussion_r1337328015
X-GitHub-Login: JamesofScout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
> @@ -29,14 +29,14 @@ let
>      sqlite lua zlib libX11 libGLU libGL ffmpeg_4
>    ];
>  
> -in stdenv.mkDerivation rec {
> +in stdenv.mkDerivation {

It appears to be working without the `rec`, it was just there already
