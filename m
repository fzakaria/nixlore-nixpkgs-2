From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2023-09-23
Date: Sat, 23 Sep 2023 16:51:16 +0000
Message-ID: <256915.rc1335042543@nixpkgs.nixlore.dev>
In-Reply-To: <256915.rc1335042036@nixpkgs.nixlore.dev>
References: <256915@nixpkgs.nixlore.dev> <256915.rc1335042036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256915#discussion_r1335042543
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
> @@ -6,7 +6,7 @@
>  , ... } @ args:
>  
>  let
> -  version = "5.10.186-rt91"; # updated by ./update-rt.sh
> +  version = "5.10.180-rt89"; # updated by ./update-rt.sh

The patch got taken down upstream with no explanation over a week ago, and no one responded when I pinged people about it, so I think we should keep it at this point.
