From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39 -> 2.39.1
Date: Mon, 14 Aug 2023 13:26:19 +0000
Message-ID: <248652.rc1293457855@nixpkgs.nixlore.dev>
In-Reply-To: <248652.patch.6883e8826a2f@nixpkgs.nixlore.dev>
References: <248652@nixpkgs.nixlore.dev> <248652.patch.6883e8826a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248652#discussion_r1293457855
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -19,35 +19,15 @@
> [...]
>      url = "mirror://kernel/linux/utils/util-linux/v${lib.versions.majorMinor version}/util-linux-${version}.tar.xz";
> -    hash = "sha256-MrMKM2zakDGC7WH+s+m5CLdipeZv4U5D77iNNxYgdcs=";
> +    hash = "sha256-iQro/4ECR70Z4nTfdug3HSAs2gGtJ3aBsOqI7qoAKGs=";
>    };
>  
>    patches = [
>      ./rtcwake-search-PATH-for-shutdown.patch
> -

looks like these changes make `fetchpatch` an unused argument. feel free to remove it, if you want to (or don't, just wanted to point it out).
