From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprwm: update and init packages
Date: Fri, 17 Mar 2023 17:52:18 +0000
Message-ID: <221617.rc1140537729@nixpkgs.nixlore.dev>
In-Reply-To: <221617.patch.66b62bf8f305@nixpkgs.nixlore.dev>
References: <221617@nixpkgs.nixlore.dev> <221617.patch.66b62bf8f305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221617#discussion_r1140537729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
> @@ -0,0 +1,113 @@
> [...]
> +          url = "https://gitlab.freedesktop.org/wlroots/wlroots/-/commit/18595000f3a21502fd60bf213122859cc348f9af.diff";
> +          sha256 = "sha256-jvfkAMh3gzkfuoRhB4E9T5X1Hu62wgUjj4tZkJm0mrI=";
> +          revert = true;
> +        })
> +      ])
> +      ++ (lib.optionals nvidiaPatches [
> +        (fetchpatch {
> +          url = "https://aur.archlinux.org/cgit/aur.git/plain/0001-nvidia-format-workaround.patch?h=hyprland-nvidia-screenshare-git";

```suggestion
          url = "https://aur.archlinux.org/cgit/aur.git/plain/nvidia.patch?h=hyprland-nvidia-git&id=757614af7729352fda534abe9eb1a88fe77dfe04";
```
