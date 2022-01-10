From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmwareLinuxNonfree -> linux-firmware
Date: Mon, 10 Jan 2022 14:47:34 +0000
Message-ID: <154159.rc781255877@nixpkgs.nixlore.dev>
In-Reply-To: <154159.rc781252952@nixpkgs.nixlore.dev>
References: <154159@nixpkgs.nixlore.dev> <154159.rc781252952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154159#discussion_r781255877
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -31,7 +31,7 @@ in {
>        type = types.bool;
>        description = ''
>          Turn on this option if you want to enable all the firmware with a license allowing redistribution.
> -        (i.e. free firmware and <literal>firmware-linux-nonfree</literal>)
> +        (i.e. free firmware and <literal>linux-firmware</literal>)

Reworded, see what you think of it now :)
