From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 03 Mar 2022 02:41:58 +0000
Message-ID: <161788.rc818267876@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc817146446@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc817146446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r818267876
X-GitHub-Login: vlinkz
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

The image has been updated to version 3.2.52
