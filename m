From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yash: 2.54 -> 2.55
Date: Fri, 25 Aug 2023 16:55:25 +0000
Message-ID: <251361.rc1305915482@nixpkgs.nixlore.dev>
In-Reply-To: <251361.patch.d07ebffdef61@nixpkgs.nixlore.dev>
References: <251361@nixpkgs.nixlore.dev> <251361.patch.d07ebffdef61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251361#discussion_r1305915482
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/yash/default.nix b/pkgs/shells/yash/default.nix
> @@ -2,11 +2,11 @@
> [...]
> +  version = "2.55";
>  
>    src = fetchurl {
> -    url = "https://osdn.net/dl/yash/yash-${version}.tar.xz";
> -    hash = "sha256-RKCsHM98Os7PvqAn2MDJMPE6goBlvjGAVc4RMBU5GDk=";
> +    url = "https://github.com/magicant/yash/releases/download/${version}/yash-${version}.tar.xz";
> +    hash = "sha256-l82AnV4hazxK+uQjefG9T1CCt8FtUeKC1gpQFPvJ4fY=";
>    };

Can this become a `fetchFromGitHub` since we get the source from github.com?
