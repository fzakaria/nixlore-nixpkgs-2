From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:06:55 +0000
Message-ID: <207605.rc1058563633@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.5e4eb3caa164@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.5e4eb3caa164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058563633
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
> @@ -1,13 +1,24 @@
> -{ buildPecl, lib, pcre2 }:
> +{ buildPecl, lib, php, pcre2, fetchFromGitHub, nix-update-script }:
>  
> -buildPecl {
> +let
> +  version = "v1.0.11";

```suggestion
  version = "1.0.11";
```
