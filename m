From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 13:01:35 +0000
Message-ID: <186564.rc945702794@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945702794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/maude/default.nix b/pkgs/development/interpreters/maude/default.nix
> @@ -22,9 +22,9 @@ stdenv.mkDerivation {
>      sha256 = "b112d7843f65217e3b5a9d40461698ef8dab7cbbe830af21216dfb924dc88a2f";
>    };
>  
> -  nativeBuildInputs = [ unzip ];
> +  nativeBuildInputs = [ unzip makeWrapper ];
>    buildInputs = [
> -    flex bison ncurses buddy tecla gmpxx libsigsegv makeWrapper cln yices
> +    flex bison ncurses buddy tecla gmpxx libsigsegv cln yices

```suggestion
    ncurses buddy tecla gmpxx libsigsegv cln yices
```
