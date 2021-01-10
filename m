From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Sun, 10 Jan 2021 11:58:35 +0000
Message-ID: <107784.rc554556859@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.714eca6967a0@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.714eca6967a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r554556859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
> @@ -4,16 +4,31 @@ sourcePerArch:
> [...]
>  , alsaLib
> -, freetype
>  , fontconfig
> -, zlib
> -, xorg
> +, freetype
>  , libffi
> +, xorg

```suggestion
, libX11
, libXext
, libXi
, libXrender
, libXtst
```
