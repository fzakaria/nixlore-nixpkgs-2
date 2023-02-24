From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: init 2.7.1; migrate to cudaPackages
Date: Fri, 24 Feb 2023 22:35:05 +0000
Message-ID: <217410.rc1117758185@nixpkgs.nixlore.dev>
In-Reply-To: <217410.rc1117501477@nixpkgs.nixlore.dev>
References: <217410@nixpkgs.nixlore.dev> <217410.rc1117501477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217410#discussion_r1117758185
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -0,0 +1,160 @@
> [...]
> +, hipblas
> +, hipsparse
> +, openmp
> +, cudaSupport ? true
> +, rocmSupport ? false
> +, gpuTargets ? [ ]
> +  # magmaRelease :: Release
> +, magmaRelease

i usually just alphabetize everything, eg with VSCode's "Sort lines ascending" command. Honestly we don't have a strict style guide for these things yet so as long as it's some sensible ordering scheme it should be fine
