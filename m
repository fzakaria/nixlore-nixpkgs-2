From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Sun, 10 Jan 2021 12:02:43 +0000
Message-ID: <107784.rc554557330@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.20b4ec51515d@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.20b4ec51515d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r554557330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/8.nix b/pkgs/development/compilers/zulu/8.nix
> @@ -33,36 +48,48 @@ in stdenv.mkDerivation {
> [...]
> +    fontconfig
> +    freetype
> +    stdenv.cc.cc # libstdc++.so.6
> +    xorg.libX11
> +    xorg.libXext
> +    xorg.libXi
> +    xorg.libXrender
> +    xorg.libXtst

```suggestion
    libX11
    libXext
    libXi
    libXrender
    libXtst
```
