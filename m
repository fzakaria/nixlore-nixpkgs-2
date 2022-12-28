From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:03:19 +0000
Message-ID: <207605.rc1058562314@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.51e1f61039fb@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.51e1f61039fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058562314
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
> @@ -1,10 +1,17 @@
> -{ buildPecl, lib, pcre2 }:
> +{ buildPecl, lib, pcre2, fetchFromGitHub, nix-update-script }:
>  
> -buildPecl {
> +let
> +  version = "v5.1.22";

```suggestion
  version = "5.1.22";
```
