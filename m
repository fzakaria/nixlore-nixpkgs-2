From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4: add libcurl to application library path
Date: Mon, 13 Dec 2021 16:30:00 +0000
Message-ID: <150471.rc767921133@nixpkgs.nixlore.dev>
In-Reply-To: <150471.patch.d7b6075cdc54@nixpkgs.nixlore.dev>
References: <150471@nixpkgs.nixlore.dev> <150471.patch.d7b6075cdc54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150471#discussion_r767921133
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -23,7 +23,7 @@ let
>      "x86_64-linux" = "x64";
>    }.${stdenv.hostPlatform.system};
>  
> -  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango ];
> +  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango curl.out ];

```suggestion
  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango curl ];
```
