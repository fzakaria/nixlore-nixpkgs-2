From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Sun, 17 Jan 2021 10:00:36 +0000
Message-ID: <107845.rc559125674@nixpkgs.nixlore.dev>
In-Reply-To: <107845.r570041192@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.r570041192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r559125674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel2/default.nix b/pkgs/development/libraries/openbabel2/default.nix
> @@ -0,0 +1,31 @@
> +{stdenv, fetchurl, fetchpatch, cmake, zlib, libxml2, eigen, python, cairo, pcre, pkgconfig }:

Because this is just a different version of the same library the path should be 

``pkgs/development/libraries/openbabel/2.nix``

Please correct me if this is not true.

```suggestion
{stdenv, lib, fetchurl, fetchpatch, cmake, zlib, libxml2, eigen, python, cairo, pcre, pkg-config }:
```
