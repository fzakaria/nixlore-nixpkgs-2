From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobwars: init at 2.00
Date: Sat, 09 Jan 2021 20:50:26 +0000
Message-ID: <108884.rc554471409@nixpkgs.nixlore.dev>
In-Reply-To: <108884.patch.56a83d03bf06@nixpkgs.nixlore.dev>
References: <108884@nixpkgs.nixlore.dev> <108884.patch.56a83d03bf06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108884#discussion_r554471409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blobwars/default.nix b/pkgs/games/blobwars/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, pkgconfig, gettext, SDL2, SDL2_image, SDL2_mixer, SDL2_net, SDL2_ttf, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "blobwars";
> +  version = "2.00";
> +  src = fetchurl {

```suggestion
  version = "2.00";

  src = fetchurl {
```
