From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bayesian-optimization: 1.2.0 -> 1.4.3; unbreak on darwin
Date: Sat, 20 May 2023 12:20:20 +0000
Message-ID: <232994.rc1199605183@nixpkgs.nixlore.dev>
In-Reply-To: <232994.rc1199604888@nixpkgs.nixlore.dev>
References: <232994@nixpkgs.nixlore.dev> <232994.rc1199604888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232994#discussion_r1199605183
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
> @@ -4,54 +4,42 @@
> [...]
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
> +    broken = stdenv.isLinux && stdenv.isAarch64;
>      description = ''
>        A Python implementation of global optimization with gaussian processes
>      '';
>      homepage = "https://github.com/fmfn/BayesianOptimization";

Thanks!
