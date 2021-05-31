From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ustreamer
Date: Mon, 31 May 2021 03:21:28 +0000
Message-ID: <124955.rc642186916@nixpkgs.nixlore.dev>
In-Reply-To: <124955.rc642104832@nixpkgs.nixlore.dev>
References: <124955@nixpkgs.nixlore.dev> <124955.rc642104832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124955#discussion_r642186916
X-GitHub-Login: samueldr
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

Sadly, by GPL's wording, it's not part of the main license.

The mention is observable in project files:

 - https://github.com/pikvm/ustreamer/blob/a97f08eac8aa1defdb2565f6f14301f23ab71c6f/tools/common.py#L8-L11

Though sometimes projects don't do it this way and it becomes a mess to actually know :/.
