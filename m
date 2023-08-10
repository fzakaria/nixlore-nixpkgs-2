From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Thu, 10 Aug 2023 11:36:41 +0000
Message-ID: <240989.rc1289990087@nixpkgs.nixlore.dev>
In-Reply-To: <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1289990087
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

Why remove this?
