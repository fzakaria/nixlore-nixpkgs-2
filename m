From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.numpyro: add missing input for tests
Date: Sun, 14 May 2023 19:24:48 +0000
Message-ID: <231808.rc1193197016@nixpkgs.nixlore.dev>
In-Reply-To: <231808.patch.e639bfd14d09@nixpkgs.nixlore.dev>
References: <231808@nixpkgs.nixlore.dev> <231808.patch.e639bfd14d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231808#discussion_r1193197016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
> @@ -10,7 +10,7 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "h5netcdf";
> +  pname = "git comm";

Please revert
