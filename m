From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Wed, 09 Sep 2020 15:14:38 +0000
Message-ID: <97479.c689629474@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-689629474
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since last time [this](https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-587231983) was useful to many, here's one way to build all packages which have you as maintainer:
> 
>     * ~apply #97514~ Pull from master so you have the latest build.nix mentioned below
> 
>     * run `nix-build maintainers/scripts/build.nix --argstr maintainer fgaz` (adjust the maintainer name to yourself)

@fgaz won't this build on master? Don't we want to test the nixos-20.09 branch?
