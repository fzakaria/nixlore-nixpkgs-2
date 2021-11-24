From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra6 6-0-644-0 -> 6-0-676-0
Date: Wed, 24 Nov 2021 06:03:28 +0000
Message-ID: <147202.rc755724311@nixpkgs.nixlore.dev>
In-Reply-To: <147202.patch.a34736a38fb8@nixpkgs.nixlore.dev>
References: <147202@nixpkgs.nixlore.dev> <147202.patch.a34736a38fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147202#discussion_r755724311
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra6.nix b/pkgs/applications/science/math/geogebra/geogebra6.nix
> @@ -1,7 +1,7 @@
> -{ lib, stdenv, unzip, fetchurl, electron_6, makeWrapper, geogebra }:
> +{ lib, stdenv, unzip, fetchurl, electron_12, makeWrapper, geogebra }:

Would be better to set it on top level:
```
  geogebra6 = callPackage ../applications/science/math/geogebra/geogebra6.nix {
    electron = electron_12;
  };
```
