From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Fri, 11 Aug 2023 12:07:08 +0000
Message-ID: <240989.rc1291262271@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1289990087@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1289990087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1291262271
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -29,14 +28,14 @@ in
>  
>      finalPackage = mkOption {
>        type = types.package;
> -      readOnly = true;

I'm not sure where this would be useful, considering the Nixpkgs derivation is updated based on the flake one, and both have those flags.
