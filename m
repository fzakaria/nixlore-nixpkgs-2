From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs: 2.1.0 -> 2.1.1
Date: Sat, 18 Sep 2021 14:10:38 +0000
Message-ID: <138168.rc711595318@nixpkgs.nixlore.dev>
In-Reply-To: <138168.rc710373366@nixpkgs.nixlore.dev>
References: <138168@nixpkgs.nixlore.dev> <138168.rc710373366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138168#discussion_r711595318
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -207,23 +207,23 @@ in {
> [...]
> -    latestCompatibleLinuxPackages = linuxPackages_5_13;
> +    latestCompatibleLinuxPackages = linuxPackages_5_14;
>  
>      # this package should point to a version / git revision compatible with the latest kernel release
> -    version = "unstable-2021-08-30";
> -    rev = "3b89d9518df2c7fd747e349873a3d4d498beb20e";
> +    version = "2.1.1";
> +    # rev = "0000000000000000000000000000000000000000";

Sorry, I commented on the wrong line.
