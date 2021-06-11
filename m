From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Fri, 11 Jun 2021 23:00:07 +0000
Message-ID: <125451.rc650302441@nixpkgs.nixlore.dev>
In-Reply-To: <125451.rc650186668@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.rc650186668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r650302441
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -30,6 +30,15 @@ in
> [...]
> +      useDeviceTree = mkOption {
> +        default = true;
> +        type = types.bool;
> +        description = ''
> +          Whether to generate Device Tree-related directives in the
> +          extlinux configuration.
> +        '';
> +      };

Good idea. For the last sentence, maybe we can have something like "Note that this affects all generations, regardless of the setting value *used in their configurations*?"
