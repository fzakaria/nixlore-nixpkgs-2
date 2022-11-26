From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxpanel: use gtk3 by default
Date: Sat, 26 Nov 2022 23:36:22 +0000
Message-ID: <202962.rc1032844588@nixpkgs.nixlore.dev>
In-Reply-To: <202962.patch.e61cc2ab0265@nixpkgs.nixlore.dev>
References: <202962@nixpkgs.nixlore.dev> <202962.patch.e61cc2ab0265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202962#discussion_r1032844588
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxpanel/default.nix b/pkgs/desktops/lxde/core/lxpanel/default.nix
> @@ -7,10 +7,13 @@
> [...]
>  , keybinder
> +, keybinder3
>  , gtk2
> +, gtk3
>  , libX11
>  , libfm
>  , libwnck2
> +, libwnck3

Oops, turns out this is an alias.
