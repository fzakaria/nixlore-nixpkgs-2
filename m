From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2023-09-23
Date: Sat, 23 Sep 2023 16:46:35 +0000
Message-ID: <256915.rc1335042036@nixpkgs.nixlore.dev>
In-Reply-To: <256915.patch.bbe6d96631a6@nixpkgs.nixlore.dev>
References: <256915@nixpkgs.nixlore.dev> <256915.patch.bbe6d96631a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256915#discussion_r1335042036
X-GitHub-Login: Mindavi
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

To the eye this looks like a downgrade?
