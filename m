From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: init at unstable-2021-04-08
Date: Wed, 14 Apr 2021 04:52:43 +0000
Message-ID: <119387.rc612934950@nixpkgs.nixlore.dev>
In-Reply-To: <119387.patch.3943b3ddf21b@nixpkgs.nixlore.dev>
References: <119387@nixpkgs.nixlore.dev> <119387.patch.3943b3ddf21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119387#discussion_r612934950
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv ,fetchFromGitHub
> +, zig, pkg-config, scdoc
> +, wayland ,xwayland, wayland-protocols, wlroots
> +, libxkbcommon, pixman, libudev, libevdev, libX11, libGL
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "river";

```suggestion
  pname = "river";
  version = "unstable-2021-04-08";
```
