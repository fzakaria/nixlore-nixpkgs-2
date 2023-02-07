From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 17:35:59 +0000
Message-ID: <215056.rc1098992396@nixpkgs.nixlore.dev>
In-Reply-To: <215056.rc1098579833@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.rc1098579833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1098992396
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/6.x.nix b/pkgs/applications/graphics/ImageMagick/6.x.nix
> @@ -109,10 +110,13 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

https://github.com/NixOS/nixpkgs/issues/215162 tracking issue for this nuisance.
