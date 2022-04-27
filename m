From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 02:09:38 +0000
Message-ID: <170528.rc859313054@nixpkgs.nixlore.dev>
In-Reply-To: <170528.rc859304309@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.rc859304309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859313054
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -435,6 +412,31 @@ in {
> [...]
> +      CONFIG_USB_STORAGE=y
> +      CONFIG_USB_FUNCTION_MASS_STORAGE=y
> +      CONFIG_USB_EHCI_HCD=y
> +      CONFIG_USB_EHCI_GENERIC=y
> +      CONFIG_USB_OHCI_HCD=y
> +
> +      CONFIG_USB_XHCI_BRCM=y
> +    '';

Removed to stay close to mainline.
