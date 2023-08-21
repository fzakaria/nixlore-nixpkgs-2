From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: add optional Hyprland dependencies
Date: Mon, 21 Aug 2023 14:04:44 +0000
Message-ID: <248228.rc1300161071@nixpkgs.nixlore.dev>
In-Reply-To: <248228.patch.6d71fd1c0ba0@nixpkgs.nixlore.dev>
References: <248228@nixpkgs.nixlore.dev> <248228.patch.6d71fd1c0ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248228#discussion_r1300161071
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -8,6 +8,7 @@
>  , pango
>  , python310Packages
>  , wrapGAppsHook
> +, hyprlandSupport ? false, wlr-randr

```suggestion
, hyprlandSupport ? false
, wlr-randr
```
