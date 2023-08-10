From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: add optional Hyprland dependencies
Date: Thu, 10 Aug 2023 14:58:15 +0000
Message-ID: <248228.rc1290268956@nixpkgs.nixlore.dev>
In-Reply-To: <248228.patch.6d71fd1c0ba0@nixpkgs.nixlore.dev>
References: <248228@nixpkgs.nixlore.dev> <248228.patch.6d71fd1c0ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248228#discussion_r1290268956
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -8,6 +8,7 @@
>  , pango
>  , python310Packages
>  , wrapGAppsHook
> +, hyprlandSupport ? false, wlr-randr

is this truly limited to hyprland or is it just a general requirement? wlr-randr isn't hyprland specific.

EDIT: Nvm. https://github.com/nwg-piotr/nwg-displays/blob/master/nwg_displays/tools.py#L89 shows they only require it for hyprland.
