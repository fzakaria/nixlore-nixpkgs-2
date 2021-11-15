From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Mon, 15 Nov 2021 17:55:09 +0000
Message-ID: <141650.rc749558110@nixpkgs.nixlore.dev>
In-Reply-To: <141650.patch.354b24078289@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.patch.354b24078289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r749558110
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, stdenv, fetchFromGitHub, rustPlatform, libiconv, Security }:
> +{ lib, stdenv, nixosTests, fetchFromGitHub, rustPlatform, libiconv, Security }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "agate";
> -  version = "3.1.0";
> +  version = "3.1.3";

```suggestion
  version = "3.2.0";
```
