From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 12:41:04 +0000
Message-ID: <111375.rc567420392@nixpkgs.nixlore.dev>
In-Reply-To: <111375.rc567356213@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev> <111375.rc567356213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#discussion_r567420392
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -21,6 +21,13 @@ let
>    buildKernel = any (n: n == configFile) [ "kernel" "all" ];
>    buildUser = any (n: n == configFile) [ "user" "all" ];
>  
> +  # remove this patch at the next ZFS release

Yeah. Just say anything bigger than 2.0.1.
