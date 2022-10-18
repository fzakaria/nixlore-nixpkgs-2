From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 18 Oct 2022 17:47:08 +0000
Message-ID: <191665.rc998541392@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#discussion_r998541392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,180 @@
> [...]
> +- a Nix-store only disk image: useful when the test _do not need_ bootloader
> +- a full-fledged NixOS installation disk image: useful when the test _do need_ to test the bootloader
> +
> +## Features
> +
> +- whether to produce a Nix-store only image or not, **this can be incompatible with other options**
> +- arbitrary NixOS configuration ;
> +- multiple partition table layouts: EFI, legacy, legacy + GPT, hybrid, none ;

We should mention the variable how to change that.
