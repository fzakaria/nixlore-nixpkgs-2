From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: add support for svg icons
Date: Wed, 16 Aug 2023 13:33:15 +0000
Message-ID: <249515.rc1295906620@nixpkgs.nixlore.dev>
In-Reply-To: <249515.patch.34812e87d132@nixpkgs.nixlore.dev>
References: <249515@nixpkgs.nixlore.dev> <249515.patch.34812e87d132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249515#discussion_r1295906620
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -6,6 +6,8 @@
>  , gdk-pixbuf
>  , withWayland ? false
>  , gtk-layer-shell
> +, librsvg
> +, wrapGAppsHook

please move `wrapGAppsHook` to after `pkg-config`, and `librsvg` to before `withWayland`

> Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first. (Last line in `CONTRIBUTING.md`)
