From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Sun, 20 Nov 2022 23:40:08 +0000
Message-ID: <201951.rc1027375409@nixpkgs.nixlore.dev>
In-Reply-To: <201951.patch.34e2d7945041@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev> <201951.patch.34e2d7945041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#discussion_r1027375409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -11,33 +11,45 @@
> [...]
>  let
> -  mkNoto = { pname, weights }:
> -    stdenvNoCC.mkDerivation {
> +  mkNoto = { pname, weights, variants ? [] }:
> +    stdenvNoCC.mkDerivation rec {
>        inherit pname;
> -      version = "2020-01-23";
> +      version = "v20201206-phase3";

```suggestion
      version = "20201206-phase3";
```
