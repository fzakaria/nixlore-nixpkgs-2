From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmod: 2.0.3 -> 2.1.0
Date: Thu, 11 Nov 2021 13:24:52 +0000
Message-ID: <144847.rc747496224@nixpkgs.nixlore.dev>
In-Reply-To: <144847.patch.1e02f864377a@nixpkgs.nixlore.dev>
References: <144847@nixpkgs.nixlore.dev> <144847.patch.1e02f864377a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144847#discussion_r747496224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/portmod/default.nix b/pkgs/games/portmod/default.nix
> @@ -1,22 +1,22 @@
>  { lib, callPackage, python3Packages, fetchFromGitLab, cacert,
>    rustPlatform, bubblewrap, git, perlPackages, imagemagick, fetchurl, fetchzip,
> -  jre, makeWrapper, tr-patcher, tes3cmd, fetchpatch }:
> +  jre, makeWrapper, tr-patcher, tes3cmd, fetchpatch, openmw }:

```suggestion
, jre, makeWrapper, tr-patcher, tes3cmd, openmw }:
```
