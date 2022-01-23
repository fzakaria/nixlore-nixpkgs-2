From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lzwolf: init at 20220104
Date: Sun, 23 Jan 2022 14:53:42 +0000
Message-ID: <117437.rc790287588@nixpkgs.nixlore.dev>
In-Reply-To: <117437.patch.290b04c5a8cf@nixpkgs.nixlore.dev>
References: <117437@nixpkgs.nixlore.dev> <117437.patch.290b04c5a8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117437#discussion_r790287588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lzwolf/default.nix b/pkgs/games/lzwolf/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, fetchFromBitbucket, p7zip, cmake
> +, SDL2, bzip2, zlib, libjpeg
> +, libsndfile, mpg123
> +, SDL2_net, SDL2_mixer }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lzwolf";
> +  version = "20220104";

```suggestion
  version = "unstable-2022-01-04";
```
