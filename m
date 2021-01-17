From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.gvusb2: init at 2020-07-27-unstable
Date: Sun, 17 Jan 2021 08:35:58 +0000
Message-ID: <109560.rc559097625@nixpkgs.nixlore.dev>
In-Reply-To: <109560.patch.a621e9e5a8e6@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev> <109560.patch.a621e9e5a8e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560#discussion_r559097625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gvusb2/Makefile.patch b/pkgs/os-specific/linux/gvusb2/Makefile.patch
> @@ -0,0 +1,17 @@
> [...]
> +index e666392..e1a341b 100644
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -3,8 +3,10 @@ obj-m += gvusb2-sound.o gvusb2-video.o
> + gvusb2-sound-y := gvusb2-snd.o gvusb2-core.o
> + gvusb2-video-y := gvusb2-vid.o gvusb2-v4l2.o gvusb2-core.o gvusb2-i2c.o
> + 
> ++KERNEL_SOURCE_DIR := /lib/modules/$(shell uname -r)/build

Why do we need this patch? It looks like it changes nothing for me.
