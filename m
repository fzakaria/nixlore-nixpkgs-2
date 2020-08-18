From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.cuda: Mark as unfree because of deps
Date: Tue, 18 Aug 2020 23:33:37 +0000
Message-ID: <95771.rc472550309@nixpkgs.nixlore.dev>
In-Reply-To: <95771.patch.108c60705e31@nixpkgs.nixlore.dev>
References: <95771@nixpkgs.nixlore.dev> <95771.patch.108c60705e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95771#discussion_r472550309
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2760,6 +2760,7 @@ dont-distribute-packages:
>    - boolector
>    - ccelerate-cuda

Not related to this PR, but `ccelerate-cuda` is probably a mispelling of `accelerate-cuda`.

There is no `ccelerate-cuda` package on Hackage: https://hackage.haskell.org/package/ccelerate-cuda
