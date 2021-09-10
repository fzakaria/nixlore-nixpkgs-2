From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erofs-utils: 1.2.1 -> 1.3
Date: Fri, 10 Sep 2021 18:51:10 +0000
Message-ID: <137172.rc706400317@nixpkgs.nixlore.dev>
In-Reply-To: <137172.patch.3b25308d3c87@nixpkgs.nixlore.dev>
References: <137172@nixpkgs.nixlore.dev> <137172.patch.3b25308d3c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137172#discussion_r706400317
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/erofs-utils/default.nix b/pkgs/os-specific/linux/erofs-utils/default.nix
> @@ -2,23 +2,24 @@
> [...]
> +  buildInputs = [ fuse libuuid lz4 ];
>  
>    configureFlags = [ "--enable-fuse" ];
>  
>    meta = with lib; {
>      description = "Userspace utilities for linux-erofs file system";
> -    license = with licenses; [ gpl2 ];
> +    license = with licenses; [ gpl2Only ];

https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/tree/mkfs/main.c#n1 says gpl2Plus
