From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.12 -> 2.1.13
Date: Thu, 28 Sep 2023 07:30:16 +0000
Message-ID: <257755.rc1339659915@nixpkgs.nixlore.dev>
In-Reply-To: <257755.patch.94146957746e@nixpkgs.nixlore.dev>
References: <257755@nixpkgs.nixlore.dev> <257755.patch.94146957746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257755#discussion_r1339659915
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -26,7 +27,7 @@ callPackage ./generic.nix args {
>    ];
>  
>    # this package should point to the latest release.
> -  version = "2.1.12";
> +  version = "2.1.13";

Please also bump unstable to the same version.
