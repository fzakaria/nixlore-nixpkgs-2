From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] randomx: 1.1.9 -> 1.1.10
Date: Mon, 15 Aug 2022 02:55:18 +0000
Message-ID: <186623.rc945395450@nixpkgs.nixlore.dev>
In-Reply-To: <186623.rc945267661@nixpkgs.nixlore.dev>
References: <186623@nixpkgs.nixlore.dev> <186623.rc945267661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186623#discussion_r945395450
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20994,7 +20994,7 @@ with pkgs;
>  
>    qgnomeplatform = libsForQt5.callPackage ../development/libraries/qgnomeplatform { };
>  
> -  randomx = callPackage ../development/libraries/randomx { };
> +  randomx = darwin.apple_sdk_11_0.callPackage ../development/libraries/randomx { };

It's a hopefully temporary fix while the sdk issues are being resolved https://github.com/NixOS/nixpkgs/pull/176661 but yeah, for now we need to put up with some imperfect solutions.
