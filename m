From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: allow overriding networkingOptions
Date: Sat, 24 Dec 2022 03:05:32 +0000
Message-ID: <167064.rc1056720569@nixpkgs.nixlore.dev>
In-Reply-To: <167064.patch.cfbb2fd8bc63@nixpkgs.nixlore.dev>
References: <167064@nixpkgs.nixlore.dev> <167064.patch.cfbb2fd8bc63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167064#discussion_r1056720569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -826,7 +826,7 @@ in
>        };
>      };
>  
> -    virtualisation.qemu.networkingOptions =
> +    virtualisation.qemu.networkingOptions = mkDefault (

```suggestion
    virtualisation.qemu.networkingOptions = mkDefault
```
