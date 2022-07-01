From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRubyGem: fix bundix cross
Date: Fri, 01 Jul 2022 15:32:23 +0000
Message-ID: <175871.rc912063582@nixpkgs.nixlore.dev>
In-Reply-To: <175871.rc889621331@nixpkgs.nixlore.dev>
References: <175871@nixpkgs.nixlore.dev> <175871.rc889621331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175871#discussion_r912063582
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -19,17 +19,18 @@ buildGoPackage rec {
>  
>    subPackages = [ "." ];
>  
> -  preBuild = ''
> +  # fork/exec /build/go-build2056524003/b001/exe/mangen: exec format error

git-lfs was fixed in https://github.com/NixOS/nixpkgs/pull/177799
