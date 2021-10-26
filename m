From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thiefmd: init at 0.2.4
Date: Tue, 26 Oct 2021 07:14:50 +0000
Message-ID: <142806.rc736219089@nixpkgs.nixlore.dev>
In-Reply-To: <142806.patch.03023512770f@nixpkgs.nixlore.dev>
References: <142806@nixpkgs.nixlore.dev> <142806.patch.03023512770f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142806#discussion_r736219089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thiefmd/default.nix b/pkgs/applications/editors/thiefmd/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, stdenv, fetchgit, fetchurl, wrapGAppsHook, cmake, desktop-file-utils, glib,
> +meson, ninja, pkg-config, vala, clutter, discount, gtk3, gtksourceview4, gtkspell3,

Inputs with line beaks start with a , at the beginning of the line.
