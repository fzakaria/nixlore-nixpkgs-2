From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: init at 0.2.0
Date: Tue, 26 Oct 2021 19:55:17 +0000
Message-ID: <143037.rc736871941@nixpkgs.nixlore.dev>
In-Reply-To: <143037.rc736870903@nixpkgs.nixlore.dev>
References: <143037@nixpkgs.nixlore.dev> <143037.rc736870903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143037#discussion_r736871941
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, gtk3
> +, withWayland ? false

I added a eww-wayland entry in all-packages.nix since that's what upstream did
https://github.com/elkowar/eww/blob/955271bbd57a997032a3a72d0f6a09e5bc11c945/flake.nix#L37
