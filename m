From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.9.1 -> 0.10.1
Date: Sat, 14 Jan 2023 02:58:59 +0000
Message-ID: <210324.rc1070202649@nixpkgs.nixlore.dev>
In-Reply-To: <210324.patch.db76c9e04a75@nixpkgs.nixlore.dev>
References: <210324@nixpkgs.nixlore.dev> <210324.patch.db76c9e04a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210324#discussion_r1070202649
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29787,7 +29801,9 @@ with pkgs;
>  
>    waybar = callPackage ../applications/misc/waybar {};
>  
> -  waylock = callPackage ../applications/misc/waylock {};
> +  waylock = callPackage ../applications/misc/waylock {
> +    zig = zig_0_9_1;

Each of these changes should be in a separate commit, documenting why this is needed.
