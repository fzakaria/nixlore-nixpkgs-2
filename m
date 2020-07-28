From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Tue, 28 Jul 2020 09:09:31 +0000
Message-ID: <91353.rc461434427@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc446120628@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc446120628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r461434427
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/templates/hardware-configuration.nix.tera b/nixos/modules/installer/tools/nixos-generate-config/templates/hardware-configuration.nix.tera
> @@ -0,0 +1,29 @@
> [...]
> +{
> +  imports = {{ imports }};
> +
> +  boot.initrd.availableKernelModules = {{ initrd_available_kernel_modules }};
> +  boot.initrd.kernelModules = {{ initrd_kernel_modules }};
> +  boot.kernelModules = {{ kernel_modules }};
> +  boot.extraModulePackages = {{ module_packages }};
> +{%- for fs in filesystems %}

It's not usable yet. I will post updates as I add new features.
