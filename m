From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: add libpng to sagelib, import package update patches
Date: Sun, 19 Mar 2023 15:12:09 +0000
Message-ID: <221718.rc1141392811@nixpkgs.nixlore.dev>
In-Reply-To: <221718.patch.a1e27cf0e95c@nixpkgs.nixlore.dev>
References: <221718@nixpkgs.nixlore.dev> <221718.patch.a1e27cf0e95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221718#discussion_r1141392811
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -119,6 +120,7 @@ buildPythonPackage rec {
>      givaro
>      glpk
>      gsl
> +    libpng

Should this be in `propagatedBuildInputs`? Tests also seem to pass changing `buildInputs` instead.
