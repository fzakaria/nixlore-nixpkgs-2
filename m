From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Sun, 22 May 2022 22:50:07 +0000
Message-ID: <100519.rc878936705@nixpkgs.nixlore.dev>
In-Reply-To: <100519.rc730308770@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev> <100519.rc730308770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#discussion_r878936705
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -205,6 +245,7 @@ in
>          ''
>            BusID "${pCfg.nvidiaBusId}"
>            ${optionalString syncCfg.allowExternalGpu "Option \"AllowExternalGpus\""}
> +          ${optionalString cfg.powerManagement.finegrained "Option \"NVreg_DynamicPowerManagement=0x02\""}

see https://github.com/NixOS/nixpkgs/pull/174057
