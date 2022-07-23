From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 08:22:09 +0000
Message-ID: <182218.rc928096028@nixpkgs.nixlore.dev>
In-Reply-To: <182218.patch.66327cf6873a@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.patch.66327cf6873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928096028
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35928,6 +35928,8 @@ with pkgs;
>  
>    bcompare = libsForQt5.callPackage ../applications/version-management/bcompare {};
>  
> +  xp-pen-deco-01-v2-driver = libsForQt5.callPackage ../misc/drivers/xp-pen-deco-01-v2-driver {};

~~Versioning should also not be apart of the top-level attribute name, and the path in nixpkgs.~~ Not relevant anymore.

I think this should be moved to `pkgs/os-specific/linux`.

The curly brackets should also have a space inbetween, like this: `{ }`
