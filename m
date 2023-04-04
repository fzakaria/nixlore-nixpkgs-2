From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: init
Date: Tue, 04 Apr 2023 23:23:58 +0000
Message-ID: <221730.rc1157858201@nixpkgs.nixlore.dev>
In-Reply-To: <221730.patch.e6e8c6a2d566@nixpkgs.nixlore.dev>
References: <221730@nixpkgs.nixlore.dev> <221730.patch.e6e8c6a2d566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221730#discussion_r1157858201
X-GitHub-Login: lilyinstarlight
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

```suggestion
        You can manually launch Hyprland by executing {command}`Hyprland` on a TTY.
```

Maybe use the "command" md type here?
