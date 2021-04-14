From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: 1.8.29 -> 1.9.11
Date: Wed, 14 Apr 2021 19:32:31 +0000
Message-ID: <119226.rc613532508@nixpkgs.nixlore.dev>
In-Reply-To: <119226.patch.db8813af52b9@nixpkgs.nixlore.dev>
References: <119226@nixpkgs.nixlore.dev> <119226.patch.db8813af52b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119226#discussion_r613532508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
> @@ -1,29 +1,23 @@
> [...]
> -assert stdenv.isDarwin -> SystemConfiguration != null
> -                       && Foundation != null;
> +{ lib, stdenv, fetchFromGitHub, zlib, libpng, SystemConfiguration, Foundation }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.8.29";
> +  version = "1.9.11";
>    pname = "htmldoc";

```suggestion
  pname = "htmldoc";
  version = "1.9.11";
```
