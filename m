From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 12:58:38 +0000
Message-ID: <186564.rc945699245@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945699245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pspp/default.nix b/pkgs/applications/science/math/pspp/default.nix
> @@ -13,10 +13,10 @@ stdenv.mkDerivation rec {
>      sha256 = "0lqrash677b09zxdlxp89z6k02y4i23mbqg83956dwl69wc53dan";
>    };
>  
> -  nativeBuildInputs = [ pkg-config texinfo python3 ];
> +  nativeBuildInputs = [ pkg-config texinfo python3 makeWrapper ];
>    buildInputs = [ libxml2 readline zlib perl cairo gtk3 gsl

```suggestion
  buildInputs = [
    libxml2 readline zlib perl cairo gtk3 gsl
```
