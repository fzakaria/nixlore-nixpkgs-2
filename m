From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 22 Mar 2022 00:56:53 +0000
Message-ID: <165188.rc831679486@nixpkgs.nixlore.dev>
In-Reply-To: <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev> <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#discussion_r831679486
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -249,35 +316,31 @@ in
> [...]
> -          BusID "${pCfg.nvidiaBusId}"
> -          ${optionalString syncCfg.allowExternalGpu "Option \"AllowExternalGpus\""}
> -          ${optionalString cfg.powerManagement.finegrained "Option \"NVreg_DynamicPowerManagement=0x02\""}
> -        '';
> -      screenSection =
> -        ''
> -          Option "RandRRotation" "on"
> -          ${optionalString syncCfg.enable "Option \"AllowEmptyInitialConfiguration\""}

This option is already on by default
