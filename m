From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 13:13:53 +0000
Message-ID: <98044.rc488655941@nixpkgs.nixlore.dev>
In-Reply-To: <98044.r488665519@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.r488665519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488655941
X-GitHub-Login: ryantm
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

3.99.2 is a pre-release/dev version, we have a policy of packaging the latest stable release, or currently 3.32.0
