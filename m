From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asitop: init at 0.0.23
Date: Sun, 21 May 2023 13:27:14 +0000
Message-ID: <233224.rc1199766689@nixpkgs.nixlore.dev>
In-Reply-To: <233224.rc1199760857@nixpkgs.nixlore.dev>
References: <233224@nixpkgs.nixlore.dev> <233224.rc1199760857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233224#discussion_r1199766689
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -64,6 +64,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>  
>    inherit apple_sdk apple_sdk_10_12 apple_sdk_11_0;
>  
> +  asitop = pkgs.python3Packages.callPackage ../os-specific/darwin/asitop { };

And `darwin.asitop` -> `asitop` in the commit message.
