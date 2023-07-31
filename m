From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Mon, 31 Jul 2023 01:03:42 +0000
Message-ID: <245677.rc1278656059@nixpkgs.nixlore.dev>
In-Reply-To: <245677.rc1277442182@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev> <245677.rc1277442182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1278656059
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -380,6 +380,8 @@ in {
>  
>      lenovo-legion-module = callPackage ../os-specific/linux/lenovo-legion { };
>  
> +    linux-gpib-kernel = callPackage ../applications/science/electronics/linux-gpib/linux-gpib-kernel { };

Updated the package name but retaining package directory name.
