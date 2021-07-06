From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Tue, 06 Jul 2021 15:31:23 +0000
Message-ID: <129359.rc664663598@nixpkgs.nixlore.dev>
In-Reply-To: <129359.rc664116870@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.rc664116870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r664663598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/skype4pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/skype4pidgin/default.nix
> @@ -1,41 +0,0 @@
> -{ lib, stdenv, fetchurl, pkg-config, pidgin, libnotify, gdk-pixbuf, glib, dbus

It should be a throw with the reason why the package was removed.
