From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmwareLinuxNonfree -> linux-firmware
Date: Mon, 10 Jan 2022 15:24:02 +0000
Message-ID: <154159.rc781289717@nixpkgs.nixlore.dev>
In-Reply-To: <154159.patch.d72a2e7baf39@nixpkgs.nixlore.dev>
References: <154159@nixpkgs.nixlore.dev> <154159.patch.d72a2e7baf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154159#discussion_r781289717
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -31,7 +31,7 @@ in {
>        type = types.bool;
>        description = ''
>          Turn on this option if you want to enable all the firmware with a license allowing redistribution.
> -        (i.e. free firmware and <literal>firmware-linux-nonfree</literal>)
> +        (i.e. free and non-free firmware contained in <literal>linux-firmware</literal>)

Hmm, this sounds confusing, as this option will enable not *just* the (free and non-free) firmware from `linux-firmware`, but also some others (`intel2200BGFirmware`, `rtl8192su-firmware`, `rt5677-firmware`, ...).

I don't feel strongly about this, so feel free to ignore, but I still think just removing this line would be clearest ;)
