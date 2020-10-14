From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Wed, 14 Oct 2020 21:15:43 +0000
Message-ID: <100519.rc504976544@nixpkgs.nixlore.dev>
In-Reply-To: <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.patch.44a7573032c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r504976544
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -63,6 +63,15 @@ in
>        '';
>      };
>  
> +    hardware.nvidia.powerManagement.finegrained = mkOption {

RTD3 power management is experimental so I would probably not include it. Nor is it a pain to set up as probably editing Xorg configuration so it might be better to exclude it.
