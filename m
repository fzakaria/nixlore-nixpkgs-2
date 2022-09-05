From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Mon, 05 Sep 2022 08:54:59 +0000
Message-ID: <188970.rc962661449@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc962359482@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc962359482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r962661449
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, opencl-headers
> +, swig
> +, cython
> +, numpy
> +, cudatoolkit
> +, clang
> +, enableClang ? true
> +, enableCuda ? false

There is no **need** to change. I think the defaults are reasonable. And such config options are used for the tensorflow and pytorch packages as well?
