From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 09:01:09 +0000
Message-ID: <258863.rc1347057395@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346424140@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346424140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347057395
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/costa/default.nix b/pkgs/development/libraries/science/math/costa/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [ mpi ];
> +
> +  cmakeFlags = [
> +    "-DCOSTA_SCALAPACK=CUSTOM"
> +    "-DSCALAPACK_ROOT=${scalapack}"
> +    # Required due to broken CMake files
> +    #"-DCMAKE_INSTALL_LIBDIR=lib"
> +    #"-DCMAKE_INSTALL_INCLUDEDIR=include"

Ha, copy and paste leftover from SPLA. :grimacing:
