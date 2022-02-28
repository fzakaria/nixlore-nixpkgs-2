From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Mon, 28 Feb 2022 13:39:39 +0000
Message-ID: <152957.rc815896506@nixpkgs.nixlore.dev>
In-Reply-To: <152957.patch.b79969213215@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.patch.b79969213215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r815896506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -112,13 +110,18 @@ buildPythonPackage rec {
> [...]
>  
>    meta = {
>      maintainers = [ lib.maintainers.SomeoneSerge ];
>      license = lib.licenses.bsd2;
>      description = "Open source Structure-from-Motion pipeline from Mapillary";
>      homepage = "https://opensfm.org/";
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
