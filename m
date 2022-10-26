From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mepo: 0.4.2 -> 1.1, init module
Date: Wed, 26 Oct 2022 20:36:02 +0000
Message-ID: <197275.rc1006163237@nixpkgs.nixlore.dev>
In-Reply-To: <197275.patch.e6b777307252@nixpkgs.nixlore.dev>
References: <197275@nixpkgs.nixlore.dev> <197275.patch.e6b777307252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197275#discussion_r1006163237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -54,30 +53,35 @@ in stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
>      description = "Fast, simple, and hackable OSM map viewer";
> -    homepage = "https://sr.ht/~mil/mepo/";
> +    longDescription = ''
> +      It is recommended to use the corresponding NixOS module.
> +      If you use this package directly, make sure to install a menu program in your `$PATH`.
> +      Recomended is `pkgs.gnome.zenity`.

```suggestion
      If you use this package directly, make sure to install a menu program in your `$PATH` like `pkgs.gnome.zenity`.
```
