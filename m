From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-camera: init at 1.4.8
Date: Mon, 20 Feb 2023 02:39:07 +0000
Message-ID: <216738.rc1111403606@nixpkgs.nixlore.dev>
In-Reply-To: <216738.patch.b21e6f2c5809@nixpkgs.nixlore.dev>
References: <216738@nixpkgs.nixlore.dev> <216738.patch.b21e6f2c5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216738#discussion_r1111403606
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-camera/default.nix b/pkgs/desktops/deepin/apps/deepin-camera/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    qtmultimedia
> +    ffmpeg
> +    ffmpegthumbnailer
> +    libusb1
> +    portaudio
> +    libv4l
> +  ] ++ (with gst_all_1 ; [
> +    gstreamer.dev

```suggestion
    gstreamer
```
