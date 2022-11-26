From: "Huy-Ngo" <Huy-Ngo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Sat, 26 Nov 2022 05:45:25 +0000
Message-ID: <202698.rc1032743603@nixpkgs.nixlore.dev>
In-Reply-To: <202698.rc1032573878@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev> <202698.rc1032573878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#discussion_r1032743603
X-GitHub-Login: Huy-Ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14339,6 +14339,8 @@ with pkgs;
>    haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
>    inherit (haxePackages) hxcpp;
>  
> +  honk = callPackage ../servers/honk { };

ah darn, i didn't notice the headings
