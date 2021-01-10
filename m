From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Sun, 10 Jan 2021 12:03:18 +0000
Message-ID: <107784.rc554557391@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.6e3d7fbb7cec@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.6e3d7fbb7cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r554557391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
> @@ -33,33 +49,47 @@ in stdenv.mkDerivation {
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
