From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Wed, 20 Oct 2021 11:38:33 +0000
Message-ID: <141866.rc732684445@nixpkgs.nixlore.dev>
In-Reply-To: <141866.rc732664822@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.rc732664822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r732684445
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, fetchFromGitHub, python3, glib, cairo, pango, pkg-config, libxcb, xcbutilcursor }:
> +{ lib, fetchFromGitHub, python3, glib, cairo, pango, pkg-config, libxcb, xcbutilcursor, enableWayland ? true }:

It can reduce the closure size for people who are not interested in wayland support.
