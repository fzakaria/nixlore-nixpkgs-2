From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 10 Mar 2025 15:34:26 +0000
Message-ID: <225743.c2711003310@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2711003310
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You sure the camera's working without v4l2-relayd, which is only enabled once the hardware.ipu6.enable is turned on? There is a chance that your camera data is not collected via ipu6, but directly from the camera with libcamera and the relative kernel module. Could you share more information about the hardware build, and dmesg output?

@peigongdsd I'm not sure what you mean. I think libcamera is involved but it worked without enabling hardware.ipu6.enable, and also working in the live GNOME in https://releases.nixos.org/nixos/unstable/nixos-25.05beta764203.36fd87baa908.

I also restore ChromeOS firmware on that Chromebook yesterday so I can't test Linux stuff on it anymore.
