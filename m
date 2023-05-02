From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: enable wayland
Date: Tue, 02 May 2023 05:58:10 +0000
Message-ID: <228061.rc1182115026@nixpkgs.nixlore.dev>
In-Reply-To: <228061.patch.427de9f36422@nixpkgs.nixlore.dev>
References: <228061@nixpkgs.nixlore.dev> <228061.patch.427de9f36422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228061#discussion_r1182115026
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -50,6 +58,12 @@ stdenv.mkDerivation rec {
> [...]
>        libharu
>        libepoxy
> +      libdecor
> +#      waylandpp
> +      wayland
> +      wayland-protocols
> +      libffi
> +      libxkbcommon

At least some of these should go in the “not darwin” conditional below.
