From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Sun, 07 Feb 2021 18:22:12 +0000
Message-ID: <112302.rc571661363@nixpkgs.nixlore.dev>
In-Reply-To: <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r571661363
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/debian-devscripts/default.nix b/pkgs/tools/misc/debian-devscripts/default.nix
> @@ -16,7 +16,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "0xy1nvqrnifx46g8ch69pk31by0va6hn10wpi1fkrsrgncanjjh1";
>    };
>  
> -  buildInputs = [ unzip xz dpkg libxslt python setuptools makeWrapper curl gnupg diffutils ] ++
> +  nativeBuildInputs = [ unzip ];

A tar.xz
