From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2020.3 -> 2021.8.0
Date: Mon, 20 Feb 2023 13:55:32 +0000
Message-ID: <214762.rc1111990017@nixpkgs.nixlore.dev>
In-Reply-To: <214762.patch.920acaedd0af@nixpkgs.nixlore.dev>
References: <214762@nixpkgs.nixlore.dev> <214762.patch.920acaedd0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214762#discussion_r1111990017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,90 +1,37 @@
> [...]
> -    substitute "${pcTemplate}" "$out/lib/pkgconfig/tbb.pc" \
> -      --subst-var-by CMAKE_INSTALL_PREFIX "$out" \
> -      --subst-var-by CMAKE_INSTALL_LIBDIR "lib" \
> -      --subst-var-by CMAKE_INSTALL_INCLUDEDIR "include" \
> -      --subst-var-by TBB_VERSION "${version}" \
> -      --subst-var-by TBB_LIB_NAME "tbb"
> -  '';
> +  enableParallelBuilding = true;

That is already set by cmake
