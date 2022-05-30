From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 00:21:44 +0000
Message-ID: <175128.rc884346069@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884325010@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884325010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884346069
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/obtaining.chapter.md b/nixos/doc/manual/installation/obtaining.chapter.md
> @@ -1,24 +1,21 @@
> [...]
> -from. [](#sec-booting-from-usb) describes the preferred method to
> -prepare a USB stick. A number of alternative methods are presented in
> -the [NixOS Wiki](https://nixos.wiki/wiki/NixOS_Installation_Guide#Making_the_installation_media).
> +page](https://nixos.org/download.html#nixos-iso). Follow the instructions in
> +[](#sec-booting-from-usb) to create a bootable USB flash drive.
> +
> +If you have a very old system that can't boot from USB, you can burn the image
> +to an empty CD. NixOS might not work very well on such old systems.

do you mean it should be deduped?
