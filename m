From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Thu, 23 Mar 2023 14:36:20 +0000
Message-ID: <222710.rc1146298265@nixpkgs.nixlore.dev>
In-Reply-To: <222710.rc1146191834@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev> <222710.rc1146191834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#discussion_r1146298265
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -1,34 +1,67 @@
> [...]
> +, ffmpeg-full
> +, CoreFoundation
> +, cmake
> +, openimageio2
> +, openexr_3
> +, portaudio
> +, imath
> +, qt6

This PR updates olive from Qt5 to Qt6, but doesn't change that `all-packages.nix` uses `libsForQt5`, that seems inconsistent... how about https://github.com/MatthewCroughan/nixpkgs/pull/1 ?
