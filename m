From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Meson bump
Date: Sat, 01 Jan 2022 21:45:28 +0000
Message-ID: <153082.rc777141254@nixpkgs.nixlore.dev>
In-Reply-To: <153082.patch.cb7da00e3339@nixpkgs.nixlore.dev>
References: <153082@nixpkgs.nixlore.dev> <153082.patch.cb7da00e3339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153082#discussion_r777141254
X-GitHub-Login: primeos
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

Not a blocker but I hate those refactorings in unrelated commits (it's a bad commit practice). We should either reformat all of Nixpkgs at once or packages individually. A commit like https://github.com/NixOS/nixpkgs/pull/153082/commits/3d74e5725990dee4b934a8a1be8f8aa615c5da9e ("wlroots 0.15: change meson attribute - Meson 0.60 is the default now") shouldn't contain such unrelated changes.
