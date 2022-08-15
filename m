From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 12:57:05 +0000
Message-ID: <186564.rc945697340@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945697340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lyx/default.nix b/pkgs/applications/misc/lyx/default.nix
> @@ -12,10 +12,10 @@ mkDerivation rec {
>    };
>  
>    # LaTeX is used from $PATH, as people often want to have it with extra pkgs
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
>    buildInputs = [
>      qtbase qtsvg python3 file/*for libmagic*/ bc

```suggestion
    qtbase qtsvg python3 bc
    file # for libmagic
```
