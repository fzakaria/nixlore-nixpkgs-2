From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: init
Date: Wed, 05 Apr 2023 00:05:38 +0000
Message-ID: <221730.rc1157879967@nixpkgs.nixlore.dev>
In-Reply-To: <221730.rc1157858201@nixpkgs.nixlore.dev>
References: <221730@nixpkgs.nixlore.dev> <221730.rc1157858201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221730#discussion_r1157879967
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/hyprland.nix b/nixos/modules/programs/hyprland.nix
> @@ -0,0 +1,87 @@
> [...]
> +in
> +{
> +  options.programs.hyprland = {
> +    enable = mkEnableOption null // {
> +      description = mdDoc ''
> +        Hyprland, the dynamic tiling Wayland compositor that doesn't sacrifice on its looks.
> +
> +        You can manually launch Hyprland by executing "exec Hyprland" on a TTY.

Right, I forgot about it. Do you maybe have a list of all the md types supported in Nixpkgs? I always forget them.
