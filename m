From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineStaging: fix mingwSupport
Date: Wed, 30 Dec 2020 00:36:42 +0000
Message-ID: <107916.rc549897707@nixpkgs.nixlore.dev>
In-Reply-To: <107916.patch.1fb875c036c4@nixpkgs.nixlore.dev>
References: <107916@nixpkgs.nixlore.dev> <107916.patch.1fb875c036c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107916#discussion_r549897707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -1,6 +1,7 @@
>  { stdenv, lib, pkgArches, callPackage,
>    name, version, src, mingwGccs, monos, geckos, platforms,
> -  pkgconfig, fontforge, makeWrapper, flex, bison,
> +  bison, flex, fontforge, makeWrapper, pkgconfig,

```suggestion
  bison, flex, fontforge, makeWrapper, pkg-config,
```
