From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 10 Mar 2025 07:03:35 +0000
Message-ID: <225743.c2709614744@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2709614744
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> reporting success
> 
> device: Redrix (HP Elite Dragonfly Chromebook) Kernel: Linux 6.12.17 nixos-version: 25.05beta764203.36fd87baa908
> 
> Idk what happened but without changing any config, even just downloading the NixOS installer today, the camera works **OOTB**!
> 
> No ipu6 option enabling needed in NixOS for this Chromebook.

You sure the camera's working without v4l2-relayd, which is only enabled once the hardware.ipu6.enable is turned on? There is a chance that your camera data is not collected via ipu6, but directly from the camera with libcamera and the relative kernel module.  Could you share more information about the hardware build, and dmesg output?
