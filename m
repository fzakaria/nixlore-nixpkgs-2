From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Thu, 23 Mar 2023 15:09:31 +0000
Message-ID: <222710.rc1146348045@nixpkgs.nixlore.dev>
In-Reply-To: <222710.rc1146191834@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev> <222710.rc1146191834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#discussion_r1146348045
X-GitHub-Login: MatthewCroughan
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

Oh okay, that's right. I didn't realise it was already being callPackaged in that way. I'm really surprised that qt5's callPackage works despite me using qt6 everywhere.
