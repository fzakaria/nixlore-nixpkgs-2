From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.8.1 -> 0.9.0
Date: Sat, 25 Dec 2021 20:41:03 +0000
Message-ID: <151518.rc775168704@nixpkgs.nixlore.dev>
In-Reply-To: <151518.rc775168294@nixpkgs.nixlore.dev>
References: <151518@nixpkgs.nixlore.dev> <151518.rc775168294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151518#discussion_r775168704
X-GitHub-Login: suhr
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

Then it should be `zig = zig_0_8_1;`, so this PR could be merged before the wlroots update hits the master.
