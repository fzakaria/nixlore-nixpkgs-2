From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Add support for the unfree Fujitsu ScanSnap drivers
Date: Fri, 30 Jul 2021 13:25:31 +0000
Message-ID: <132074.rc679922946@nixpkgs.nixlore.dev>
In-Reply-To: <132074.patch.64752dcbacce@nixpkgs.nixlore.dev>
References: <132074@nixpkgs.nixlore.dev> <132074.patch.64752dcbacce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132074#discussion_r679922946
X-GitHub-Login: sternenseemann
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

Why are you using a submodule here?
