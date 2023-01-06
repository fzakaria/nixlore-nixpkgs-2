From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 12:57:43 +0000
Message-ID: <209100.rc1063415299@nixpkgs.nixlore.dev>
In-Reply-To: <209100.patch.3d440c1c1eaa@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev> <209100.patch.3d440c1c1eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#discussion_r1063415299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/prebuilt.nix b/pkgs/development/interpreters/python/pypy/prebuilt.nix
> @@ -67,9 +67,13 @@ in with passthru; stdenv.mkDerivation {
>      inherit sha256;
>    };
>  
> -  buildInputs = [ which ];
> +  buildInputs = deps;

```suggestion
  buildInputs = [
    bzip2
    gdbm
    sqlite
    zlib
    openssl
    expat
    ncurses6
    tcl-8_5
    tk-8_5
  ];
```
