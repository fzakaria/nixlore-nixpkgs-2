From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 13:04:42 +0000
Message-ID: <186564.rc945707067@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945707067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
> @@ -36,12 +36,12 @@ stdenv.mkDerivation rec {
> [...]
>      mono
>      unzip
> +    makeWrapper
>    ];
>  
>    buildInputs = [
>      dotnetPackages.Nuget
>      glibcLocales

```suggestion
    dotnet-sdk
    dotnetPackages.Nuget
    glibcLocales
    makeWrapper
    mono
    unzip
```
