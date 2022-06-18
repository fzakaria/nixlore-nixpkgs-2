From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xanmod-kernels: add TT variant as dev
Date: Sat, 18 Jun 2022 16:56:52 +0000
Message-ID: <178165.rc900995787@nixpkgs.nixlore.dev>
In-Reply-To: <178165.rc900995371@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev> <178165.rc900995371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165#discussion_r900995787
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -7,6 +7,12 @@ let
>      hash = "sha256-MeH9RUPDiuN22eAZ18v+N3aIT18dQ3FnTkcQV0MjB4k=";
>    };
>  
> +  stableTTVariant = {

It isn't guaranteed that it will be TT forever (it was CacULE before). So I'm leaning towards naming it `dev` instead since it's under development.
