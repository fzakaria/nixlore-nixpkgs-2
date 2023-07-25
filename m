From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Tue, 25 Jul 2023 01:34:44 +0000
Message-ID: <244706.rc1272905424@nixpkgs.nixlore.dev>
In-Reply-To: <244706.patch.d6964c54d044@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev> <244706.patch.d6964c54d044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#discussion_r1272905424
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -30,6 +30,16 @@ in lib.makeOverridable ({
> [...]
>    # a list of { name=..., patch=..., extraConfig=...} patches
>    kernelPatches ? [],
> +  # KBUILD_IMAGE
> +  kernelTarget ? null,
> +  # a list of install targets, e.g. :
> +  # - uinstall for uImage, U-Boot wrapped image
> +  # - zinstall for zImage, self-extracting images
> +  # - install, the generic binary image

```suggestion
```

(see suggestion above where I relocated these comments)
