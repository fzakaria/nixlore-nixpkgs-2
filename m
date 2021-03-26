From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Fri, 26 Mar 2021 08:49:18 +0000
Message-ID: <117656.rc602107926@nixpkgs.nixlore.dev>
In-Reply-To: <117656.patch.3d3b4e69f103@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev> <117656.patch.3d3b4e69f103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#discussion_r602107926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
> @@ -2,8 +2,7 @@
>  , xkeyboard_config, libxcb, libxml2
>  , python3
>  , libX11
> -# To enable the "interactive-wayland" subcommand of xkbcli:
> -, withWaylandSupport ? false, wayland, wayland-protocols

We need to keep this option and can enable it by default on linux. Darwin does not support wayland.
