From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Fri, 25 Nov 2022 16:01:16 +0000
Message-ID: <202698.rc1032573878@nixpkgs.nixlore.dev>
In-Reply-To: <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev> <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#discussion_r1032573878
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14339,6 +14339,8 @@ with pkgs;
>    haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
>    inherit (haxePackages) hxcpp;
>  
> +  honk = callPackage ../servers/honk { };

Please move this below the `### SERVERS` heading, currently this is below the `### DEVELOPMENT / COMPILERS` heading
