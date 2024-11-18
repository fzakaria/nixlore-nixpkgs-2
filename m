From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Mon, 18 Nov 2024 22:49:42 +0000
Message-ID: <260754.c2484296574@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2484296574
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only issue i remember was somewhere between the switch from 6.1 LTS to 6.6 LTS, the kernel panicked in stage 1 with the DTB bundled with the 0.3 release of rpi-uefi. I copied over the one built from the nix flake and the system booted again.
> 
> But that was obviously after UEFI initialized the HW, etc.
> 
> For initial setup, i followed [this](https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1908664693) comment from @RyanGibb, more or less (gptfdisk), but basically, it's just GPT with a FAT32 partition and extracting the files from the latest rpi5-uefi release zip-file onto it. 
> 
> The last thing i could think of is a different bootloader?
> 
> rpi-eeprom-update
> BOOTLOADER: up to date
>    CURRENT: Fri Feb 16 03:28:41 PM UTC 2024 (1708097321)
>     LATEST: Fri Feb 16 03:28:41 PM UTC 2024 (1708097321)
>    RELEASE: default (/nix/store/62bvhy29i92qb1v2zvvq9ra3j859s7j8-raspberrypi-eeprom-2024.02.16-2712/lib/firmware/raspberrypi/bootloader-2712/default)
>             Use raspi-config to change the release.
> 
> I don't know if the rpi-eeprom-update output is indeed correct, though, considering i'm not running RaspberryPi OS.
> 
> Admittedly, i haven't _seen_ (via HDMI) my Pi booting for quite a while now, so i can't tell if it's still working, but i'm about to switch to the 24.11 Beta and i'll wire up HDMI for the next reboot and have a peak.

Thanks for all the advice, I've done all these already, maybe I will just give it another shot tomorrow...

So far I managed to have the nixos-installer show up, but once I select any option in the initial menu, the screen turns black but active. I was just so surprised nobody else seemed to have this problem.
