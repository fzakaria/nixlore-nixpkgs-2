From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 13:05:29 +0000
Message-ID: <186564.rc945707873@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945707873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/megaglest/default.nix b/pkgs/games/megaglest/default.nix
> @@ -37,9 +37,9 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
>    buildInputs = [ git curl SDL2 xercesc openal lua libpng libjpeg libvlc wxGTK
> -    glib cppunit fontconfig freetype ftgl glew libogg libvorbis makeWrapper libGLU ];
> +    glib cppunit fontconfig freetype ftgl glew libogg libvorbis libGLU ];

```suggestion
    glib cppunit fontconfig freetype ftgl glew libogg libvorbis libGLU
  ];
```
