From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 12:56:35 +0000
Message-ID: <186564.rc945696860@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945696860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/eaglemode/default.nix b/pkgs/applications/misc/eaglemode/default.nix
> @@ -10,9 +10,9 @@ stdenv.mkDerivation rec {
>      sha256 = "10zxih7gmyhq0az1mnsw2x563l4bbwcns794s4png8rf4d6hjszm";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
>    buildInputs = [ perl libX11 libXinerama libjpeg libpng libtiff
> -    librsvg glib gtk2 libXxf86vm libXext poppler xine-lib ghostscript makeWrapper ];
> +    librsvg glib gtk2 libXxf86vm libXext poppler xine-lib ghostscript ];

```suggestion
    librsvg glib gtk2 libXxf86vm libXext poppler xine-lib ghostscript
  ];
```
