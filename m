From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 01 Mar 2022 21:16:29 +0000
Message-ID: <161788.rc817146446@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r817146446
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -1,24 +1,26 @@
> [...]
> +, qtbase, qtquickcontrols, qtsvg, qttools, qtwebengine, util-linux, tzdata
> +, ckbcomp, xkeyboard_config, mkDerivation, nixos-extensions ? false
>  }:
>  
>  mkDerivation rec {
>    pname = "calamares";
> -  version = "3.2.44.3";
> +  version = "3.2.49.1";

It seem your image does still have the old version.

![Screenshot from 2022-03-01 22-14-20](https://user-images.githubusercontent.com/91113/156250082-9789135b-616a-4fd8-8da1-b8e934d2a101.png)

Please update the image after you have incorporated all the suggestions, so we can retest.
