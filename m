From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srain: init at 1.3.0
Date: Mon, 08 Nov 2021 02:51:08 +0000
Message-ID: <144992.rc744373723@nixpkgs.nixlore.dev>
In-Reply-To: <144992.patch.8ea080fa3591@nixpkgs.nixlore.dev>
References: <144992@nixpkgs.nixlore.dev> <144992.patch.8ea080fa3591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144992#discussion_r744373723
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, gtk3
> +, libconfig, libsoup, libsecret, openssl, gettext
> +, glib, glib-networking, appstream-glib, dbus-glib, gnome
> +, python3, python3Packages # sphinx-build
> +, meson, ninja, makeWrapper, wrapGAppsHook

Any reasons to add `makeWrapper`?
```suggestion
, meson, ninja, wrapGAppsHook
```
