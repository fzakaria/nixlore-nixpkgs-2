From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Sat, 02 Jul 2022 02:55:02 +0000
Message-ID: <179817.rc912311473@nixpkgs.nixlore.dev>
In-Reply-To: <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r912311473
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  gtk4,
> +  libadwaita,
> +  blueprint-compiler,
> +  gst_all_1,
> +  ffmpeg-full,
> +  wrapGAppsHook4,
> +  appstream-glib,
> +  desktop-file-utils,

Formatter says this is preferred:
```suggestion
{ lib
, stdenv
, fetchFromGitLab
, meson
, ninja
, pkg-config
, rustPlatform
, glib
, gtk4
, libadwaita
, blueprint-compiler
, gst_all_1
, ffmpeg-full
, wrapGAppsHook4
, appstream-glib
, desktop-file-utils
```
