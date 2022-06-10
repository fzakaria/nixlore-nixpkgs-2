From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packaged jonaburgs picom fork
Date: Fri, 10 Jun 2022 11:58:55 +0000
Message-ID: <176610.rc894446519@nixpkgs.nixlore.dev>
In-Reply-To: <176610.patch.2892d2579d76@nixpkgs.nixlore.dev>
References: <176610@nixpkgs.nixlore.dev> <176610.patch.2892d2579d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176610#discussion_r894446519
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-jonaburg.nix b/pkgs/applications/window-managers/picom/picom-jonaburg.nix
> @@ -0,0 +1,13 @@
> +{ picom, lib, fetchFromGitHub }:
> +
> +picom.overrideAttrs (oldAttrs: rec {

Inherit src/meta/version/pname from a common file instead. [Example here](https://github.com/nixos/nixpkgs/tree/e0e9b52816bc782ad7f83ce44ecefb9b1b705597/pkgs/applications/networking/instant-messengers/discord/).
