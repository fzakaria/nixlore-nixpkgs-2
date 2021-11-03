From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Wed, 03 Nov 2021 12:51:50 +0000
Message-ID: <144411.rc741905007@nixpkgs.nixlore.dev>
In-Reply-To: <144411.patch.1138af35dc0f@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.patch.1138af35dc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r741905007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/pop-control-center/default.nix b/pkgs/desktops/gnome/core/pop-control-center/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "${patchDir}/pop/pop-mouse-accel.patch"
> +    "${patchDir}/pop/pop-shop.patch"
> +    # "${patchDir}/pop/pop-upgrade.patch"
> +    # "${patchDir}/pop/pop-hidpi.patch"
> +    # "${patchDir}/pop/system76-firmware.patch"
> +    "${patchDir}/pop/pop-alert-sound.patch"
> +    "${patchDir}/pop/remove-diagnostics.patch"
> +    # "${patchDir}/pop/gsettings-desktop-schemas-version.patch"

```suggestion
    "${patchDir}/pop/pop-mouse-accel.patch"
    "${patchDir}/pop/pop-shop.patch"
    "${patchDir}/pop/pop-alert-sound.patch"
    "${patchDir}/pop/remove-diagnostics.patch"
```
