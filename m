From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-scarlett-gui: init at unstable-2022-08-11
Date: Sat, 03 Dec 2022 17:05:58 +0000
Message-ID: <204164.rc1038808823@nixpkgs.nixlore.dev>
In-Reply-To: <204164.patch.2db8cdeb110c@nixpkgs.nixlore.dev>
References: <204164@nixpkgs.nixlore.dev> <204164.patch.2db8cdeb110c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204164#discussion_r1038808823
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, alsa-lib, fetchFromGitHub, gtk4, pkg-config, stdenv, wrapGAppsHook4 }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, pkg-config
, alsa-lib
, gtk4
, wrapGAppsHook4
}:
```
