From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: fix cross-compilation support
Date: Mon, 25 Apr 2022 08:40:12 +0000
Message-ID: <170126.rc857388916@nixpkgs.nixlore.dev>
In-Reply-To: <170126.rc857385232@nixpkgs.nixlore.dev>
References: <170126@nixpkgs.nixlore.dev> <170126.rc857385232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170126#discussion_r857388916
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
> @@ -34,6 +36,9 @@ stdenv.mkDerivation rec {
>      sha256 = "xvvqzGxgkuGcvnO12jnLURNJUoSlnMw2g/mnII+i6Bs=";
>    };
>  
> +  strictDeps = true;
> +
> +  depsBuildBuild = [ pkg-config ];

Will do, thanks!
