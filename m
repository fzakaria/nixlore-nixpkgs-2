From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Tue, 26 Oct 2021 12:20:30 +0000
Message-ID: <141866.rc736476922@nixpkgs.nixlore.dev>
In-Reply-To: <141866.rc732664822@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.rc732664822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r736476922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, fetchFromGitHub, python3, glib, cairo, pango, pkg-config, libxcb, xcbutilcursor }:
> +{ lib, fetchFromGitHub, python3, glib, cairo, pango, pkg-config, libxcb, xcbutilcursor, enableWayland ? true }:

Yeah sure but we don't do this for most packages because it just adds unnecessary complexity.

If you really want to remove wayland override the wayland inputs to null but that is totally unsupported.
