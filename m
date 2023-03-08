From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CrystFEL: support aarch64-linux and HDF5 on Darwin
Date: Wed, 08 Mar 2023 07:58:18 +0000
Message-ID: <218968.rc1129080540@nixpkgs.nixlore.dev>
In-Reply-To: <218968.rc1128554767@nixpkgs.nixlore.dev>
References: <218968@nixpkgs.nixlore.dev> <218968.rc1128554767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218968#discussion_r1129080540
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -38,30 +37,25 @@
> [...]
> -    version = "6.5.1";
> +    version = "8.0.0";
>      src = fetchurl {
> -      # Original mirror, now times out
> -      # url = "ftp://ftp.ccp4.ac.uk/opensource/${pname}-${version}.tar.gz";
> -      url = "https://deb.debian.org/debian/pool/main/libc/${pname}/${pname}_${version}.orig.tar.gz";
> -      sha256 = "1rfvjliny29vy5bdi6rrjaw9hhhhh72pw536xwvqipqcjlylf2r8";
> +      url = "http://ftp.ccp4.ac.uk/opensource/${pname}-${version}.tar.gz";

Fixed, thanks!
