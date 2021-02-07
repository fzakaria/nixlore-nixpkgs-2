From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Sun, 07 Feb 2021 18:23:10 +0000
Message-ID: <112302.rc571661520@nixpkgs.nixlore.dev>
In-Reply-To: <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r571661520
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vorbisgain/default.nix b/pkgs/tools/misc/vorbisgain/default.nix
> @@ -10,7 +10,8 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = [ "format" ];
>  
> -  buildInputs = [ unzip libogg libvorbis ];
> +  nativeBuildInputs = [ unzip ];

A tar.gz
