From: "brcha" <brcha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Fri, 08 Mar 2024 22:58:02 +0000
Message-ID: <240444.c1986538860@nixpkgs.nixlore.dev>
In-Reply-To: <240444@nixpkgs.nixlore.dev>
References: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-1986538860
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   programs.nix-ld.enable = true;
>   programs.nix-ld.libraries = with pkgs; [
>     curl
>     expat
>     fontconfig
>     freetype
>     fuse
>     fuse3
>     glib
>     icu
>     libclang.lib
>     libdbusmenu
>     libxcrypt-legacy
>     libxml2
>     nss
>     openssl
>     python3
>     stdenv.cc.cc
>     xorg.libX11
>     xorg.libXcursor
>     xorg.libXext
>     xorg.libXi
>     xorg.libXrender
>     xorg.libXtst
>     xz
>     zlib
>   ];
> ```
> 
> works for me with rustrover...

First time I hear of nix-ld. Thanks, I will look into it and use it to enable apps. It's mostly probable that your setup works for other jetbrains apps as well, since they are all one app, anyway.
