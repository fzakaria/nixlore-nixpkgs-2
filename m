From: "JCapucho" <JCapucho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: usb blaster support
Date: Sat, 12 Feb 2022 21:57:25 +0000
Message-ID: <156843.rc805208871@nixpkgs.nixlore.dev>
In-Reply-To: <156843.rc805193159@nixpkgs.nixlore.dev>
References: <156843@nixpkgs.nixlore.dev> <156843.rc805193159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156843#discussion_r805208871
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
> +    license = "unknown";

I did copy the original from somewhere (don't ask me where because that was ages ago), but the current version only has the IDs in common (the original was also written against a very old udev version), but since I don't know how this license problems work I decided to just mark it as unknown
