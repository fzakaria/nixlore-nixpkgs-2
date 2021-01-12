From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules-closure.sh: don't fail if firmware is missing
Date: Tue, 12 Jan 2021 08:16:40 +0000
Message-ID: <109030.c758487404@nixpkgs.nixlore.dev>
In-Reply-To: <109030@nixpkgs.nixlore.dev>
References: <109030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109030#issuecomment-758487404
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like better solution would be to set `CONFIG_USB_XHCI_PCI_RENESAS` to no or to include the firmware.
> 
> Nevermind this doesn't work.

Ok, maybe my description sounded like this is the only occurance, that is far from true I think. `i915` for example lists two firmware blobs as dependencies on my system.
The Renesas firmware is also quite special. Its packaged in [aur](https://aur.archlinux.org/packages/upd72020x-fw/) though, but with a custom [license](https://github.com/denisandroid/uPD72020x-Firmware/blob/master/License.rtf) written in the proprietary rtf format.. I somewhat doubt everybody who uses usb wants that on their system.
It also says "You may not sublicense, rent, distribute, assign, transfer or otherwise dispose of Software and its license to any third party", so I am not quite sure if its legal to package this at all.
