From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: init at 0.8.4
Date: Fri, 01 Jul 2022 00:50:45 +0000
Message-ID: <179715.rc911537222@nixpkgs.nixlore.dev>
In-Reply-To: <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
References: <179715@nixpkgs.nixlore.dev> <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179715#discussion_r911537222
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  python3,
> +  wrapGAppsHook,
> +  gobject-introspection,
> +  glib,
> +  gtk3,
> +  withCurses ? false,
> +  withGtk ? false
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, python3
, wrapGAppsHook
, gobject-introspection
, glib
, gtk3
, withCurses ? false,
, withGtk ? false
}:

```

In other words, each line begins with a comma.
