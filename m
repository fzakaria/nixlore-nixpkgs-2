From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: 2.0c -> 2.0e
Date: Fri, 18 Mar 2022 18:36:46 +0000
Message-ID: <163000.rc830259976@nixpkgs.nixlore.dev>
In-Reply-To: <163000.patch.d12c8f1382aa@nixpkgs.nixlore.dev>
References: <163000@nixpkgs.nixlore.dev> <163000.patch.d12c8f1382aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163000#discussion_r830259976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
> @@ -13,11 +13,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "SunVox";
> -  version = "2.0c";
> +  version = "2.0e";
>  
>    src = fetchurl {
>      url = "http://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip";

```suggestion
    url = "https://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip";
```
