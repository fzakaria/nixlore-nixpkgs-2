From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Sun, 07 Feb 2021 18:09:42 +0000
Message-ID: <112302.rc571659606@nixpkgs.nixlore.dev>
In-Reply-To: <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r571659606
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/irrlicht/mac.nix b/pkgs/development/libraries/irrlicht/mac.nix
> @@ -31,8 +31,8 @@ stdenv.mkDerivation rec {
>      "-DIRRLICHT_BUILD_TOOLS=OFF"
>    ];
>  
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [ unzip OpenGL Cocoa IOKit ];
> +  nativeBuildInputs = [ cmake unzip ];

fetchFromGitHub
