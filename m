From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 28 Feb 2022 12:03:40 +0000
Message-ID: <161788.rc815828984@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r815828984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -1,24 +1,26 @@
>  { lib, fetchurl, boost, cmake, extra-cmake-modules, kparts, kpmcore
> -, kservice, libatasmart, libxcb, libyamlcpp, parted, polkit-qt, python, qtbase
> -, qtquickcontrols, qtsvg, qttools, qtwebengine, util-linux, tzdata
> -, ckbcomp, xkeyboard_config, mkDerivation
> +, kservice, libatasmart, libxcb, libyamlcpp, libpwquality, parted, polkit-qt, python
> +, qtbase, qtquickcontrols, qtsvg, qttools, qtwebengine, util-linux, tzdata
> +, ckbcomp, xkeyboard_config, mkDerivation, nixos-extensions ? false

```suggestion
, ckbcomp, xkeyboard_config, mkDerivation
, nixos-extensions ? false
```
