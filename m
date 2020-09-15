From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 16:13:58 +0000
Message-ID: <98044.rc488792317@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488655941@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488655941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488792317
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv, meson, ninja, pkg-config, gettext, fetchFromGitLab
> +, python3, libhandy, libpwquality
> +, wrapGAppsHook, gtk3, glib, gobject-introspection
> +, desktop-file-utils, appstream-glib, gnome3 }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "passwordsafe";
> +  version = "3.99.2";

We could apply https://gitlab.gnome.org/World/PasswordSafe/-/commit/73b7aef155ce9ba597ebcadfb4345cbc966565e7 but if the pre-release version works, it might be more convenient to just use that.
