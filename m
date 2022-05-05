From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 05 May 2022 22:56:58 +0000
Message-ID: <147486.rc866371508@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r866371508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -37,13 +11,15 @@ let
> [...]
>        sha256 = "1rfvjliny29vy5bdi6rrjaw9hhhhh72pw536xwvqipqcjlylf2r8";
>      };
>      nativeBuildInputs = [ gfortran m4 ];
>      buildInputs = [ hdf5 gsl ];
>  
> -    configureFlags = [ "LD=${gfortran}/bin/gfortran" "FFLAGS=-fallow-argument-mismatch" ];
> +    configureFlags =
> +      [ "LD=${gfortran}/bin/gfortran" "FFLAGS=-fallow-argument-mismatch" ];

```suggestion
    configureFlags = [ "LD=${gfortran}/bin/gfortran" "FFLAGS=-fallow-argument-mismatch" ];
```
