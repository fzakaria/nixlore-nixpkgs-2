From: "aflox405" <aflox405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 11 Jun 2024 07:31:17 +0000
Message-ID: <260754.c2159998520@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2159998520
X-GitHub-Login: aflox405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for bootstrapping this, it's awesome and much appreciated work :heart: 

I've started following the combined guides of @RyanGibb and @cmacrae , but it seems I got stuck somewhere...
I prepared the SDcard, booted the USB and installed NIxOS (24.05) to the SDcard as suggested.
After rebooting, unplugging the USB drive and switching from AHCI to device tree, the PI boots into systemd-boot, I see the NixOS entry, but after selecting it, I see

```
EFI stub: Booting Linux Kernel ....
EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
EFI stub: Generating empty DTB
EFI stub: Exiting boot service ...
```

And then nothing happens. I'd appreciate any pointers :pray:
