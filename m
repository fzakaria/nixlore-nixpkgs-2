From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sat, 26 Sep 2020 01:46:35 +0000
Message-ID: <98316.rc495372491@nixpkgs.nixlore.dev>
In-Reply-To: <98316.rc495364315@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev> <98316.rc495364315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r495372491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/3.34/default.nix b/pkgs/desktops/gnome-3/core/mutter/3.34/default.nix
> @@ -105,47 +104,14 @@ stdenv.mkDerivation rec {
> [...]
> +    ./0001-EGL-Include-EGL-eglmesaext.h.patch
> +    ./0002-drop-inheritable.patch
> +    ./0003-Fix-glitches-in-gala.patch
> +    ./0004-build-use-get_pkgconfig_variable-for-sysprof-dbusdir.patch
> +    ./0005-profiler-track-changes-in-GLib-and-Sysprof.patch
> +    ./0006-meta-Add-missing-display.h-to-meta-workspace-manager.h.patch
> +    ./0007-build-bump-ABI-to-sysprof-capture-4.patch
> +    ./0008-fix-paths.patch

Oh yeah, forgot about that. Will fix.
