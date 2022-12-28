From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:04:28 +0000
Message-ID: <207605.rc1058562729@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.e8d9e7e90886@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.e8d9e7e90886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058562729
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/gnupg/default.nix b/pkgs/development/php-packages/gnupg/default.nix
> @@ -1,10 +1,17 @@
> -{ buildPecl, lib, gpgme, file, gnupg, php }:
> +{ buildPecl, lib, gpgme, file, gnupg, php, fetchFromGitHub, nix-update-script }:
>  
> -buildPecl {
> +let
> +  version = "gnupg-1.5.1";

```suggestion
  version = "1.5.1";
```
