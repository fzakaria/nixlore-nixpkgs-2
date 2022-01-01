From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Meson bump
Date: Sat, 01 Jan 2022 22:36:38 +0000
Message-ID: <153082.rc777144479@nixpkgs.nixlore.dev>
In-Reply-To: <153082.rc777141254@nixpkgs.nixlore.dev>
References: <153082@nixpkgs.nixlore.dev> <153082.rc777141254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153082#discussion_r777144479
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/0.15.nix b/pkgs/development/libraries/wlroots/0.15.nix
> @@ -1,7 +1,28 @@
> [...]
> +, vulkan-loader
> +, wayland
> +, wayland-protocols
> +, wayland-scanner
> +, xcbutilerrors
> +, xcbutilimage
> +, xcbutilrenderutil
> +, xcbutilwm

Understandable.
I prefer to do such code refactorings among other things because they did not change the semantics of the code.
Anyway I have splitted the commits in order to reflect this.
