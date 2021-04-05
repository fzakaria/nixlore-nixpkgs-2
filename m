From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:58:16 +0000
Message-ID: <108366.rc607381229@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.c67333494625@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.c67333494625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607381229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/click/default.nix b/pkgs/desktops/lomiri/click/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +# this whole thing is one huge mess, desperately need
> +{ stdenv, fetchFromGitHub
> +, autoconf, automake, libtool, perl, intltool, vala, pkg-config, getopt, python3, wrapGAppsHook
> +, glib, json-glib, libgee, gobject-introspection, systemd
> +}:
> +
> +let
> +  version = "2020-05-17";

```suggestion
  version = "unstable-2020-05-17";
```
