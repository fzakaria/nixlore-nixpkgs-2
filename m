From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Sun, 10 Jan 2021 12:03:38 +0000
Message-ID: <107784.rc554557458@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.6e3d7fbb7cec@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.6e3d7fbb7cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r554557458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
> @@ -1,7 +1,25 @@
> [...]
> +, setJavaClassPath
> +, zulu
> +# minimum dependencies
> +, alsaLib
> +, fontconfig
> +, freetype
> +, zlib
> +, xorg

```suggestion
, libX11
, libXext
, libXi
, libXrender
, libXtst
```
