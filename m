From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 02:58:05 +0000
Message-ID: <117881.rc612903001@nixpkgs.nixlore.dev>
In-Reply-To: <117881.r635056941@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.r635056941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612903001
X-GitHub-Login: samuela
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

should we submit a nixpkgs issue for this? this seems like a bug
