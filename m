From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hop-cli: init at 0.2.35
Date: Sat, 11 Mar 2023 08:26:26 +0000
Message-ID: <220600.rc1133052940@nixpkgs.nixlore.dev>
In-Reply-To: <220600.rc1133051263@nixpkgs.nixlore.dev>
References: <220600@nixpkgs.nixlore.dev> <220600.rc1133051263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220600#discussion_r1133052940
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15086,6 +15086,10 @@ with pkgs;
>    inherit (haxePackages) hxcpp;
>  
>    hop = callPackage ../development/compilers/hop { };
> +  
> +  hop-cli = callPackage ../tools/admin/hop-cli {

Ack. Thanks for catching that :)
