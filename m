From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Mon, 15 Mar 2021 02:42:18 +0000
Message-ID: <116367.rc594015480@nixpkgs.nixlore.dev>
In-Reply-To: <116367.rc593995439@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.rc593995439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r594015480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -21,7 +21,7 @@ with pkgs;
>      , pythonOnTargetForTarget
>      , self # is pythonOnHostForTarget
>      }: let
> -      pythonPackages = callPackage
> +      pythonPackagesFan = callPackage

I had quite some trouble getting this to work and in the end this just happened to work without changing to much of the existing code. I can try rec and see if that works better. Fan is just another form of Fun because I needed another variable.
