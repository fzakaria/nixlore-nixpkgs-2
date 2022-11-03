From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-wayland: 7.0-rc2 -> 7.20
Date: Thu, 03 Nov 2022 09:24:39 +0000
Message-ID: <199295.rc1012661400@nixpkgs.nixlore.dev>
In-Reply-To: <199295.patch.98550c8dfadf@nixpkgs.nixlore.dev>
References: <199295@nixpkgs.nixlore.dev> <199295.patch.98550c8dfadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199295#discussion_r1012661400
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -107,7 +107,7 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
>       libX11 libXi libXcursor libXrandr libXrender libXxf86vm libXcomposite libXext
>    ])
>    ++ lib.optionals waylandSupport (with pkgs; [
> -     wayland libxkbcommon wayland-protocols wayland.dev libxkbcommon.dev
> +     wayland libxkbcommon wayland-protocols wayland.dev libxkbcommon.dev mesa.dev

Why is this required?
