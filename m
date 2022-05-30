From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Mon, 30 May 2022 08:16:27 +0000
Message-ID: <172668.rc884547437@nixpkgs.nixlore.dev>
In-Reply-To: <172668.rc884546894@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev> <172668.rc884546894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#discussion_r884547437
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -35,8 +35,15 @@ with lib;
>    # Enable sound in graphical iso's.
>    hardware.pulseaudio.enable = true;
>  
> -  # Spice guest additions
> +  # VM guest additions to improve host-guest interaction
>    services.spice-vdagentd.enable = true;
> +  services.qemuGuest.enable = true;
> +  virtualisation.vmware.guest.enable = true;

https://github.com/NixOS/nixpkgs/pull/175445
