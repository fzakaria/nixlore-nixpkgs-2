From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Sun, 10 Jan 2021 11:59:00 +0000
Message-ID: <107784.rc554556921@nixpkgs.nixlore.dev>
In-Reply-To: <107784.patch.26fb8f91106d@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.patch.26fb8f91106d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r554556921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -38,7 +66,27 @@ let
> [...]
> +          freetype
> +          openssl # libssl.so wanted by languages/ruby/lib/mri/openssl.so
> +          stdenv.cc.cc.lib # libstdc++.so.6
> +          xorg.libX11
> +          xorg.libXext
> +          xorg.libXi
> +          xorg.libXrender
> +          xorg.libXtst

```suggestion
          libX11
          libXext
          libXi
          libXrender
          libXtst
```
