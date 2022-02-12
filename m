From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: usb blaster support
Date: Sat, 12 Feb 2022 21:29:42 +0000
Message-ID: <156843.rc805206495@nixpkgs.nixlore.dev>
In-Reply-To: <156843.rc805193159@nixpkgs.nixlore.dev>
References: <156843@nixpkgs.nixlore.dev> <156843.rc805193159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156843#discussion_r805206495
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usb-blaster-udev-rules/default.nix b/pkgs/os-specific/linux/usb-blaster-udev-rules/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      udev rules that give NixOS permission to communicate with usb blasters.
> +      To use it under NixOS, add
> +
> +        services.udev.packages = [ pkgs.usb-blaster-udev-rules ];
> +
> +      to the system configuration.
> +    '';
> +    license = "unknown";

These are just the udev rules, right? So it's up to @JCapucho as the author (unless he copied them from elsewhere)?
