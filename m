From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sublime-music: 0.11.7 -> 0.11.10
Date: Sun, 21 Mar 2021 23:59:42 +0000
Message-ID: <99663.rc598360321@nixpkgs.nixlore.dev>
In-Reply-To: <99663.patch.f5ae7e4dd77d@nixpkgs.nixlore.dev>
References: <99663@nixpkgs.nixlore.dev> <99663.patch.f5ae7e4dd77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99663#discussion_r598360321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -1,4 +1,5 @@
> -{ lib, python3Packages, gobject-introspection, gtk3, pango, wrapGAppsHook
> +{ fetchFromGitLab, lib, python3Packages, gobject-introspection, gtk3, pango, wrapGAppsHook
> +
>  , chromecastSupport ? false

```suggestion
{ fetchFromGitLab, lib, python3Packages, gobject-introspection, gtk3, pango, wrapGAppsHook
, chromecastSupport ? false
```
