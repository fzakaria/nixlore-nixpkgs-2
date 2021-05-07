From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Fri, 07 May 2021 20:06:43 +0000
Message-ID: <121834.c834742080@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-834742080
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The nice thing is that we don't need to ship a board-specific image anymore. The generic image is enough to allow end-users to get a foothold on their Raspberry Pi 4.
> 
> Does that mean that in the future i would download this image, iron it over a usb stick and boot the pi from it, then configure it with the rpi4 kernel and that's it (or alternatively build my own image which is the default aarch64 image but with rpi4 kernel)?

My understanding is that you'd need to include a few profiles. I'll document that as I write a tutorial for https://nix.dev
