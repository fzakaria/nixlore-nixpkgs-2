From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 20:54:41 +0000
Message-ID: <108562.rc561296956@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.bb3295b87e69@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.bb3295b87e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561296956
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/image-acquisition/default.nix b/pkgs/development/octave-modules/image-acquisition/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
> +    sha256 = "1amp6npkddnnz2i5rm6gvn65qrbn0nxzl2cja3dvc2xqg396wrhh";
> +  };
> +
> +  nativeBuildInputs = [
> +    libv4l
> +    libfltk

Look like `buildInputs` to me.
