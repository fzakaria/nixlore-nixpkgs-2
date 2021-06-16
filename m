From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:00:18 +0000
Message-ID: <127003.rc652832365@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652832365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imlib/default.nix b/pkgs/development/libraries/imlib/default.nix
> @@ -2,10 +2,11 @@
> [...]
> -stdenv.mkDerivation {
> -  name = "imlib-1.9.15";
> +stdenv.mkDerivation rec {
> +  pname = "imlib";
> +  version = "1.9.15";
>    src = fetchurl {
> -    url = "http://tarballs.nixos.org/imlib-1.9.15.tar.gz";
> +    url = "http://tarballs.nixos.org/imlib-${version}.tar.gz";

```suggestion
    url = "https://tarballs.nixos.org/imlib-${version}.tar.gz";
```
