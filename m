From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Mon, 05 Jul 2021 20:28:41 +0000
Message-ID: <129359.rc664116870@nixpkgs.nixlore.dev>
In-Reply-To: <129359.patch.ac79f89b704d@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.patch.ac79f89b704d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r664116870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/skype4pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/skype4pidgin/default.nix
> @@ -1,41 +0,0 @@
> -{ lib, stdenv, fetchurl, pkg-config, pidgin, libnotify, gdk-pixbuf, glib, dbus

We need to remove the call for it and also add an alias incase anyone still has it laying around.
