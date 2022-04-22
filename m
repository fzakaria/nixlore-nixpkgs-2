From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 22 Apr 2022 01:21:31 +0000
Message-ID: <168745.rc855698482@nixpkgs.nixlore.dev>
In-Reply-To: <168745.patch.317b92ef60e4@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.patch.317b92ef60e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r855698482
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -72,5 +72,8 @@ in stdenv.mkDerivation {
>      maintainers = with maintainers; [ tbenst ];
>    };
>  
> -  passthru.cudatoolkit = cudatoolkit;
> +  passthru = {
> +    # TODO: leave just cudaPackages

What's the holdup on this change? Is this something you intend to do before merging or is this for the future?
