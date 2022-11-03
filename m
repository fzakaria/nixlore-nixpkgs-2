From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] wxGTK30-gtk2: migrate most packages to wxGTK{32,30-gtk3}
Date: Thu, 03 Nov 2022 06:29:50 +0000
Message-ID: <198552.rc1012536837@nixpkgs.nixlore.dev>
In-Reply-To: <198552.rc1012522283@nixpkgs.nixlore.dev>
References: <198552@nixpkgs.nixlore.dev> <198552.rc1012522283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198552#discussion_r1012536837
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/odamex/default.nix b/pkgs/games/odamex/default.nix
> @@ -9,14 +19,36 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
>  
>    meta = {
>      homepage = "http://odamex.net/";
>      description = "A client/server port for playing old-school Doom online";
> -    license = lib.licenses.gpl2;
> -    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2Plus;

```suggestion
    license = lib.licenses.gpl2;
```
