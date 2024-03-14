From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openenclave: init at 0.14.0
Date: Thu, 14 Mar 2024 18:59:23 +0000
Message-ID: <129388.rc1525362491@nixpkgs.nixlore.dev>
In-Reply-To: <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
References: <129388@nixpkgs.nixlore.dev> <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129388#discussion_r1525362491
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openenclave/default.nix b/pkgs/development/libraries/openenclave/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    doxygen
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    #"-DENABLE_FULL_LIBCXX_TESTS=ON"
> +    #"-DENABLE_FULL_STRESS_TESTS=ON"

I would get rid of these two instead of leaving them commented out.
