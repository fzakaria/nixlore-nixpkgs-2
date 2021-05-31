From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ustreamer
Date: Mon, 31 May 2021 09:37:11 +0000
Message-ID: <124955.rc642357025@nixpkgs.nixlore.dev>
In-Reply-To: <124955.rc642104832@nixpkgs.nixlore.dev>
References: <124955@nixpkgs.nixlore.dev> <124955.rc642104832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124955#discussion_r642357025
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ustreamer/default.nix b/pkgs/applications/video/ustreamer/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    longDescription = ''
> +      µStreamer is a lightweight and very quick server to stream MJPG video from
> +      any V4L2 device to the net. All new browsers have native support of this
> +      video format, as well as most video players such as mplayer, VLC etc.
> +      µStreamer is a part of the Pi-KVM project designed to stream VGA and HDMI
> +      screencast hardware data with the highest resolution and FPS possible.
> +    '';
> +    license = licenses.gpl3;

i just put `gpl3plus` there because from reading "either version 3 of the License, or (at your option) any later version." i interpret that this means `gpl3plus`
