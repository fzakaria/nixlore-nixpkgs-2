From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tour: fix build
Date: Sun, 28 Feb 2021 15:34:53 +0000
Message-ID: <114673.rc584315072@nixpkgs.nixlore.dev>
In-Reply-To: <114673.patch.69ea22c3da1a@nixpkgs.nixlore.dev>
References: <114673@nixpkgs.nixlore.dev> <114673.patch.69ea22c3da1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114673#discussion_r584315072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-tour/default.nix b/pkgs/desktops/gnome-3/core/gnome-tour/default.nix
> @@ -15,9 +16,11 @@
>  , gnome3
>  , libhandy
>  , librsvg
> +, rustc
> +, cargo

Nitpick: why the separate parameters instead of taking them from `rustPlatform`?
