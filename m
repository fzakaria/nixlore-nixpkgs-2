From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.rider: fix internal dotnet runtime/SDK
Date: Tue, 27 Apr 2021 11:50:03 +0000
Message-ID: <120589.rc621132707@nixpkgs.nixlore.dev>
In-Reply-To: <120589.patch.bcf3e890a4d0@nixpkgs.nixlore.dev>
References: <120589@nixpkgs.nixlore.dev> <120589.patch.bcf3e890a4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120589#discussion_r621132707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, callPackage, fetchurl
>  , jdk, cmake, libxml2, zlib, python3, ncurses5
> -, dotnet-sdk_3
> +, dotnet-sdk_5
>  , autoPatchelfHook
>  , glib

```suggestion
```
