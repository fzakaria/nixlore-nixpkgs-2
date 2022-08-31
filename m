From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Wed, 31 Aug 2022 09:13:03 +0000
Message-ID: <188970.rc959353589@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc958851274@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc958851274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r959353589
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    "-DCMAKE_CXX_COMPILER=${clang}/bin/clang++"
> +    "-DBUILD_TESTING=ON"
> +    "-DOPENMM_BUILD_AMOEBA_PLUGIN=ON"
> +    "-DOPENMM_BUILD_CPU_LIB=ON"
> +    "-DOPENMM_BUILD_C_AND_FORTRAN_WRAPPERS=ON"
> +    "-DOPENMM_BUILD_DRUDE_PLUGIN=ON"
> +    "-DOPENMM_BUILD_PME_PLUGIN=ON"
> +    "-DOPENMM_BUILD_PYTHON_WRAPPERS=ON"

Is purely python3 now.
