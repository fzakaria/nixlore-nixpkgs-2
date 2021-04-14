From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 03:25:00 +0000
Message-ID: <117881.rc612910465@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc612903001@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc612903001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612910465
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/patches/1.6/0004-nix-Skip-maximum-number-of-BLAS-threads-test.patch b/pkgs/development/compilers/julia/patches/1.6/0004-nix-Skip-maximum-number-of-BLAS-threads-test.patch
> @@ -0,0 +1,32 @@
> [...]
> +From: Pontus Stenetorp <pontus@stenetorp.se>
> +Date: Thu, 8 Apr 2021 04:31:03 +0000
> +Subject: [PATCH 4/6] nix: Skip maximum number of BLAS threads test
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=UTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +Broken for Nixpkg’s OpenBLAS, does not respect the environment variable:

Although I have built OpenBLAS from source for about a decade, I am just not familiar with the Nixpkg BLAS infrastructure to determine if this is expected behaviour or not. To the best of my knowledge it is default behaviour to check the environment variable, so if they do silence it I expect that it is intention. More than happy for someone to go digging though.
