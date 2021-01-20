From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 20:50:00 +0000
Message-ID: <108562.rc561294245@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.0abd2425c7f7@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.0abd2425c7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561294245
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/control/default.nix b/pkgs/development/octave-modules/control/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
> +    sha256 = "0gjyjsxs01x0nyc4cgn3d5af17l3lzs8h4hsm57nxd3as48dbwgs";
> +  };
> +
> +  nativeBuildInputs = [
> +    gfortran
> +    lapack blas

blas and lapack should be in `buildInputs` I think.
