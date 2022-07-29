From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] showmethekey: init at 1.7.3
Date: Fri, 29 Jul 2022 08:18:40 +0000
Message-ID: <183559.rc932987651@nixpkgs.nixlore.dev>
In-Reply-To: <183559.patch.5bf5bdcd8ae6@nixpkgs.nixlore.dev>
References: <183559@nixpkgs.nixlore.dev> <183559.patch.5bf5bdcd8ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183559#discussion_r932987651
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/showmethekey/default.nix b/pkgs/applications/video/showmethekey/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pango,
> +  polkit,
> +  libinput,
> +  gtk4,
> +  wrapGAppsHook,
> +  libxkbcommon,
> +  pkg-config,
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, cmake
, glib
, meson
, ninja
, libevdev
, json-glib
, cairo
, pango
, polkit
, libinput
, gtk4
, wrapGAppsHook
, libxkbcommon
, pkg-config
}:
```
