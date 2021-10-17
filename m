From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 17 Oct 2021 06:08:07 +0000
Message-ID: <107056.rc730360102@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc721656173@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc721656173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r730360102
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
> @@ -44,8 +46,11 @@ in stdenv.mkDerivation rec {
>    buildInputs = [ hdf5 curl mpi ];
>  
>    passthru = {
> -    mpiSupport = mpiSupport;
> -    inherit mpi;
> +    inherit (hdf5) zlib;

Applied.
