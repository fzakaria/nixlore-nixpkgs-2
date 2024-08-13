From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Tue, 13 Aug 2024 12:45:09 +0000
Message-ID: <163583.rc1715232062@nixpkgs.nixlore.dev>
In-Reply-To: <163583.patch.ace45b44b8a4@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.patch.ace45b44b8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r1715232062
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15494,6 +15494,8 @@ with pkgs;
>    haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
>    inherit (haxePackages) hxcpp;
>  
> +  overrideHaxeLibFromHMM = callPackage ../build-support/haxe/override_haxe_lib_from_hmm.nix { };

Please use kebab-case for the filename.
