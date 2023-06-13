From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: remove unused build inputs
Date: Tue, 13 Jun 2023 22:11:59 +0000
Message-ID: <237625.rc1228752848@nixpkgs.nixlore.dev>
In-Reply-To: <237625.patch.bc97ac483dfc@nixpkgs.nixlore.dev>
References: <237625@nixpkgs.nixlore.dev> <237625.patch.bc97ac483dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237625#discussion_r1228752848
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -1,23 +1,22 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, substituteAll, swaybg
>  , meson, ninja, pkg-config, wayland-scanner, scdoc
>  , wayland, libxkbcommon, pcre2, json_c, libevdev
> -, pango, cairo, libinput, libcap, pam, gdk-pixbuf, librsvg
> +
> +, pango, cairo, libinput, gdk-pixbuf, librsvg

```suggestion
, pango, cairo, libinput, gdk-pixbuf, librsvg
```

nit: That random empty line seems weird - hope it's fine if I use GH with squash and merge to remove it.
