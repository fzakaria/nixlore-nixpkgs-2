From: "JCapucho" <JCapucho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: usb blaster support
Date: Thu, 17 Feb 2022 22:11:04 +0000
Message-ID: <156843.rc809510657@nixpkgs.nixlore.dev>
In-Reply-To: <156843.rc807256615@nixpkgs.nixlore.dev>
References: <156843@nixpkgs.nixlore.dev> <156843.rc807256615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156843#discussion_r809510657
X-GitHub-Login: JCapucho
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
> +    license = "unfree";

I've changed the license to free then
