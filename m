From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emote: init at 2.0.0
Date: Sun, 15 Aug 2021 02:42:00 +0000
Message-ID: <134096.rc689019242@nixpkgs.nixlore.dev>
In-Reply-To: <134096.patch.20f1be7ab7b3@nixpkgs.nixlore.dev>
References: <134096@nixpkgs.nixlore.dev> <134096.patch.20f1be7ab7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134096#discussion_r689019242
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/emote/default.nix b/pkgs/tools/inputmethods/emote/default.nix
> @@ -0,0 +1,56 @@
> +{ lib, fetchFromGitHub, python3Packages, wrapGAppsHook, gobject-introspection, gtk3, keybinder3, xdotool, pango, gdk-pixbuf, atk, librsvg }:
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
{ lib, fetchFromGitHub, buildPythonApplication, pygobject3, wrapGAppsHook, gobject-introspection, gtk3, keybinder3, xdotool, pango, gdk-pixbuf, atk, librsvg }:

buildPythonApplication rec {
```
