From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.1.0 -> 0.1.2
Date: Sun, 23 Jan 2022 03:10:14 +0000
Message-ID: <156086.rc790208373@nixpkgs.nixlore.dev>
In-Reply-To: <156086.patch.9a8e79033bc1@nixpkgs.nixlore.dev>
References: <156086@nixpkgs.nixlore.dev> <156086.patch.9a8e79033bc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156086#discussion_r790208373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -1,31 +1,16 @@
> [...]
> -, libevdev
> -, libinput
> -, libX11
> -, libGL
> -}:
> +{ lib, stdenv, fetchFromGitHub, zig, wayland, pkg-config, scdoc, xwayland
> +, wayland-protocols, wlroots, libxkbcommon, pixman, udev, libevdev, libinput
> +, libX11, libGL }:

Please revert that. One line per input is the preferred format.
