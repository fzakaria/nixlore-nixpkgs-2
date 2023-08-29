From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parsec-bin: update runtime dependencies
Date: Tue, 29 Aug 2023 18:19:07 +0000
Message-ID: <248744.rc1309196249@nixpkgs.nixlore.dev>
In-Reply-To: <248744.patch.0ed4dff7dd5a@nixpkgs.nixlore.dev>
References: <248744@nixpkgs.nixlore.dev> <248744.patch.0ed4dff7dd5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248744#discussion_r1309196249
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
> @@ -4,18 +4,18 @@
> [...]
>  , alsa-lib, openssl, udev
>  , libglvnd
> -, libX11, libXcursor, libXi, libXrandr
> +, libX11, libXcursor, libXi, libXrandr, libXfixes
>  , libpulseaudio
>  , libva
> -, ffmpeg
> +, ffmpeg, libpng, libjpeg8, curl

Nit: Could you put these each on its own line?
