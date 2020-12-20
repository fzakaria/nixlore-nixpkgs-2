From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Sun, 20 Dec 2020 22:32:34 +0000
Message-ID: <107286.rc546445651@nixpkgs.nixlore.dev>
In-Reply-To: <107286.patch.442f1ec54d73@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev> <107286.patch.442f1ec54d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#discussion_r546445651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -30,37 +30,33 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
>      url = "https://computation.llnl.gov/projects/${pname}/download/${pname}-${version}.tar.gz";
> -    sha256 = "19xwi7pz35s2nqgldm6r0jl2k0bs36zhbpnmmzc56s1n3bhzgpw8";
> +    sha256 = "Frd5mex+fyFXqh0Eyh3kojccqBUOBW0klR0MWJZvKoM=";
>    };
>  
> -  patches = [
> -    (fetchurl {

Please remove fetchurl from inputs.
