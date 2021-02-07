From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Sun, 07 Feb 2021 18:14:16 +0000
Message-ID: <112302.rc571660079@nixpkgs.nixlore.dev>
In-Reply-To: <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r571660079
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jscoverage/default.nix b/pkgs/development/tools/misc/jscoverage/default.nix
> @@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
>      ./jsfalse_to_null.patch
>    ];
>  
> -  buildInputs = [ autoconf makedepend perl python unzip zip ];
> +  nativeBuildInputs = [ unzip ];

A tar.bz2
