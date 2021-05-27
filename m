From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Thu, 27 May 2021 02:37:55 +0000
Message-ID: <124299.rc640247366@nixpkgs.nixlore.dev>
In-Reply-To: <124299.patch.1ec7d100efd2@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.patch.1ec7d100efd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r640247366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -11,19 +20,34 @@ stdenv.mkDerivation rec {
> [...]
> +    export HOME=$TMPDIR
> +  '';
> +
>    meta = with lib; {
>      description = "Cartographic Projections Library";
>      homepage = "https://proj4.org";
>      license = licenses.mit;
>      platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
