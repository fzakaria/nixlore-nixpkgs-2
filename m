From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Sat, 15 Jan 2022 06:03:53 +0000
Message-ID: <152163.rc785276013@nixpkgs.nixlore.dev>
In-Reply-To: <152163.patch.b153524b48e7@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev> <152163.patch.b153524b48e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#discussion_r785276013
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3596,7 +3596,9 @@ with pkgs;
>  
>    reg = callPackage ../tools/virtualization/reg { };
>  
> -  river = callPackage ../applications/window-managers/river { };
> +  river = callPackage ../applications/window-managers/river {
> +    zig = zig_0_8_1;
> +  };

Note: river 0.1.2 introduces zig 0.9 support https://github.com/riverwm/river/releases/tag/v0.1.2
