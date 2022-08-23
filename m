From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821au: unstable-2022-03-08 -> unstable-2022-08-22
Date: Tue, 23 Aug 2022 12:19:43 +0000
Message-ID: <188010.c1223990792@nixpkgs.nixlore.dev>
In-Reply-To: <188010@nixpkgs.nixlore.dev>
References: <188010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188010#issuecomment-1223990792
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
…ew/pr-188010/results/linuxKernel.packages.linux_lqx.rtl8821au/lib/modules/5.19.2-lqx1/kernel/net/wireless
╰─λ sudo insmod 8821au.ko
…ew/pr-188010/results/linuxKernel.packages.linux_lqx.rtl8821au/lib/modules/5.19.2-lqx1/kernel/net/wireless
╰─λ lsmod | grep 8821
8821au               2412544  0
cfg80211             1077248  5 iwlmvm,iwlmei,8821au,iwlwifi,mac80211
usbcore               331776  10 xhci_hcd,snd_usb_audio,usbhid,snd_usbmidi_lib,usb_storage,uvcvideo,8821au,btusb,xhci_pci,uas
```

Loads correctly in my 5.19 custom kernel.
