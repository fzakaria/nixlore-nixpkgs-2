From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop-1.11.33 crashes on startup with Wayland
Date: Wed, 02 Aug 2023 10:56:11 +0000
Message-ID: <238416.c1661996333@nixpkgs.nixlore.dev>
In-Reply-To: <238416@nixpkgs.nixlore.dev>
References: <238416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1661996333
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm I can reproduce one of those combinations:

Driver: Nvidia
Compositor: Hyprland
Is `NIXOS_OZONE_WL=1` set?: No
Was `--use-gl=desktop` passed?: Yes
Does it work: Yes?

`$ NIXOS_OZONE_WL=  /nix/store/ans88lqlrs559jjab71ccca93db8bni7-element-desktop-1.11.35/bin/element-desktop  --use-gl=desktop`

Any other combination either results in no window or a black window.

I'm on nixos unstable using the nvidia driver from `nvidiaPackages.production` .

However I do get horrible flicker.
