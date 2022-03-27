From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.3 -> 0.4.1
Date: Sun, 27 Mar 2022 13:47:56 +0000
Message-ID: <165600.rc835910437@nixpkgs.nixlore.dev>
In-Reply-To: <165600.patch.b4a661a46740@nixpkgs.nixlore.dev>
References: <165600@nixpkgs.nixlore.dev> <165600.patch.b4a661a46740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165600#discussion_r835910437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27525,9 +27525,8 @@ with pkgs;
>  
>    merkaartor = libsForQt5.callPackage ../applications/misc/merkaartor { };
>  
> -  mepo = callPackage ../applications/misc/mepo {
> -    zig = zig_0_8_1;
> -  };
> +  mepo = callPackage ../applications/misc/mepo { };
> +  mepo-wayland = callPackage ../applications/misc/mepo { withWayland = true; };

... to avoid this and people can easily use wayland.
