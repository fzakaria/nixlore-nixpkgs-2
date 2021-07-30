From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Add support for the unfree Fujitsu ScanSnap drivers
Date: Fri, 30 Jul 2021 13:28:28 +0000
Message-ID: <132074.rc679925156@nixpkgs.nixlore.dev>
In-Reply-To: <132074.rc679922946@nixpkgs.nixlore.dev>
References: <132074@nixpkgs.nixlore.dev> <132074.rc679922946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132074#discussion_r679925156
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
> @@ -98,6 +102,34 @@ in
>        '';
>      };
>  
> +    hardware.sane.drivers.scanSnap = mkOption {
> +      type = types.submodule ({ config, ... }: {

idk, brainfart. The module system is too complicated for my mouse brain.
