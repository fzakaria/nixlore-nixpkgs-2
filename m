From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ustreamer
Date: Sun, 30 May 2021 17:21:45 +0000
Message-ID: <124955.rc642104864@nixpkgs.nixlore.dev>
In-Reply-To: <124955.patch.acf2a84d49f0@nixpkgs.nixlore.dev>
References: <124955@nixpkgs.nixlore.dev> <124955.patch.acf2a84d49f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124955#discussion_r642104864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ustreamer/default.nix b/pkgs/applications/video/ustreamer/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      any V4L2 device to the net. All new browsers have native support of this
> +      video format, as well as most video players such as mplayer, VLC etc.
> +      µStreamer is a part of the Pi-KVM project designed to stream VGA and HDMI
> +      screencast hardware data with the highest resolution and FPS possible.
> +    '';
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ tfc ];
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
