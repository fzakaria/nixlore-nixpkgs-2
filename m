From: "fabianhauser" <fabianhauser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 16:11:35 +0000
Message-ID: <90051.rc438245116@nixpkgs.nixlore.dev>
In-Reply-To: <90051.rc438148984@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.rc438148984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438245116
X-GitHub-Login: fabianhauser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hamster-time-tracker/default.nix b/pkgs/applications/misc/hamster-time-tracker/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchzip, python3Packages, intltool, glib, itstool, wrapGAppsHook
> +, gobject-introspection, pango, gdk-pixbuf, atk, wafHook }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "hamster-time-tracker";
> +  version = "3.0.2";
> +
> +  src = fetchzip {

Fixed with abe3f94c60ea735bf33460c582aa1d726291caa8
