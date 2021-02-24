From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zs-apc-spdu-ctl: init at 0.0.2
Date: Wed, 24 Feb 2021 23:50:27 +0000
Message-ID: <114283.rc582388951@nixpkgs.nixlore.dev>
In-Reply-To: <114283.patch.d39fa1f503ca@nixpkgs.nixlore.dev>
References: <114283@nixpkgs.nixlore.dev> <114283.patch.d39fa1f503ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114283#discussion_r582388951
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libowlevelzs/default.nix b/pkgs/development/libraries/libowlevelzs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cmakeFlagsArray+=(
> +      "-DBUILD_SHARED_LIBS=true"
> +      "-DINSTALL_LIB_DIR=$out/lib"
> +      "-DINSTALL_INCLUDE_DIR=$out/include/zs/ll"
> +    )
> +  '';
> +
> +  enableParallelBuilding = true;

Not required: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
