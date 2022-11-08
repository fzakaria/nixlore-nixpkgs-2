From: "vsoch" <vsoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Tue, 08 Nov 2022 16:40:15 +0000
Message-ID: <198721.rc1016873343@nixpkgs.nixlore.dev>
In-Reply-To: <198721.rc1016497033@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.rc1016497033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1016873343
X-GitHub-Login: vsoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +, withCuda ? false, cudatoolkit
> +, withRocm ? false, rocm-runtime
> +, withFortran? false, gfortran
> +, withOpenmpi? false, openmpi
> +, withMpich ? false, mpich
> +, libunwindSupport ? true, libunwind
> +, libpfmSupport ? true, libpfm
> +, elfutilsSupport ? true, elfutils

These mirror the options that we provide in the spack package manager, so I think yes.
