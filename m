From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:06:18 +0000
Message-ID: <207605.rc1058563405@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.9501edfefb53@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.9501edfefb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058563405
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
> @@ -1,17 +1,26 @@
> [...]
> +{ lib, stdenv, buildPecl, php, valgrind, pcre2, fetchFromGitHub, nix-update-script }:
>  let
>    pname = "openswoole";
> -  version = "4.12.0";
> -in
> -buildPecl {
> -  inherit pname version;
> +  version = "v22.0.0";

```suggestion
  version = "22.0.0";
```
