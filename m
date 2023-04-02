From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-wl-dkms
Date: Sun, 02 Apr 2023 05:20:10 +0000
Message-ID: <155642.c1493226875@nixpkgs.nixlore.dev>
In-Reply-To: <155642@nixpkgs.nixlore.dev>
References: <155642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155642#issuecomment-1493226875
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MrFoxPro interesting. I'm over my depth, but interesting that we have different kernel drivers / modules in use:
>
> ```
> $ sudo lspci -vnn -d 14e4:
> 03:00.0 Network controller [0280]: Broadcom Inc. and subsidiaries BCM4322 802.11a/b/g/n Wireless LAN Controller [14e4:432b] (rev 01)
> 	Subsystem: Apple Inc. AirPort Extreme [106b:008d]
> 	Flags: bus master, fast devsel, latency 0, IRQ 20
> 	Memory at d3200000 (64-bit, non-prefetchable) [size=16K]
> 	Capabilities: [40] Power Management version 3
> 	Capabilities: [58] Vendor Specific Information: Len=78 <?>
> 	Capabilities: [e8] MSI: Enable- Count=1/1 Maskable- 64bit+
> 	Capabilities: [d0] Express Endpoint, MSI 00
> 	Capabilities: [100] Advanced Error Reporting
> 	Capabilities: [13c] Virtual Channel
> 	Capabilities: [160] Device Serial Number e9-1d-08-ff-ff-df-00-26
> 	Capabilities: [16c] Power Budgeting <?>
> 	Kernel driver in use: b43-pci-bridge
> 	Kernel modules: ssb
> ```
Possibly hardware is different, I have PCI card with this chip, and I guess you are using macbook
