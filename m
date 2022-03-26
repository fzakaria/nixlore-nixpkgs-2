From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: build fuse2fs and add output for fuse2fs
Date: Sat, 26 Mar 2022 23:40:42 +0000
Message-ID: <163882.rc835824606@nixpkgs.nixlore.dev>
In-Reply-To: <163882.rc835773405@nixpkgs.nixlore.dev>
References: <163882@nixpkgs.nixlore.dev> <163882.rc835773405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163882#discussion_r835824606
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4968,6 +4968,8 @@ with pkgs;
>  
>    e2fsprogs = callPackage ../tools/filesystems/e2fsprogs { };
>  
> +  fuse2fs = if stdenv.isLinux then e2fsprogs.fuse2fs else null;

maybe just remove that since search.nixos.org nowadays shows the outputs https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=e2fsprogs
