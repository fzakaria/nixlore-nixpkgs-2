From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwl: 0.3.1 -> 0.4
Date: Tue, 24 Jan 2023 19:49:28 +0000
Message-ID: <212462.rc1085845281@nixpkgs.nixlore.dev>
In-Reply-To: <212462.patch.04eb4cabdbbf@nixpkgs.nixlore.dev>
References: <212462@nixpkgs.nixlore.dev> <212462.patch.04eb4cabdbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212462#discussion_r1085845281
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -8,9 +8,9 @@
>  , pkg-config
>  , wayland
>  , wayland-protocols
> -, wlroots
> +, wlroots_0_16
>  , writeText
> -, enable-xwayland ? true, xwayland, libX11
> +, enable-xwayland ? true, xorg, libX11

```suggestion
, enableXWayland ? true, xorg, libX11
```

enable-… is not nixpkgs style, and wlroots already spells it `enableXWayland` too.
