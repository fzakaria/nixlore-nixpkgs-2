From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solvespace: 2.3-20190501 -> 3.0.rc2
Date: Thu, 25 Feb 2021 06:39:29 +0000
Message-ID: <114264.rc582579242@nixpkgs.nixlore.dev>
In-Reply-To: <114264.rc582575066@nixpkgs.nixlore.dev>
References: <114264@nixpkgs.nixlore.dev> <114264.rc582575066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114264#discussion_r582579242
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/solvespace/default.nix b/pkgs/applications/graphics/solvespace/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A parametric 3d CAD program";
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Only;

Oh, must've misread; the `COPYING.md` indeed indicates `gpl3Plus`
