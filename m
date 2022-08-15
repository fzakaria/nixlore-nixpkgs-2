From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 13:00:31 +0000
Message-ID: <186564.rc945701548@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945701548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opa/default.nix b/pkgs/development/compilers/opa/default.nix
> @@ -44,8 +44,9 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [ "-ocamlfind ${ocamlPackages.findlib}/bin/ocamlfind" ];
>  
> +  nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ which perl jdk openssl coreutils zlib ncurses
> -    makeWrapper gcc binutils gnumake nodejs
> +    gcc binutils gnumake nodejs

```suggestion
```
