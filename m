From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 18 Oct 2022 17:44:28 +0000
Message-ID: <191665.rc998538270@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#discussion_r998538270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,180 @@
> +# `<nixpkgs/nixos/lib/make-disk-image.nix>` {#sec-make-disk-image}
> +
> +`<nixpkgs/nixos/lib/make-disk-image.nix>` is a function to create _disk image_ in multiple formats: raw, QCOW2 (QEMU image format), QCOW2-Compressed (compressed version), VDI (Virtual Box native format), VPC (VirtualPC).
> +
> +There are two operations mode for this function:
> +
> +- either, you want only a Nix store disk image, it can be done using `cptofs` without any virtual machine involved ;
> +- either, you want a full NixOS install on the disk, it will start a virtual machine to perform various tasks such as partitionning, installation and bootloader installation.

```suggestion
- or, you want a full NixOS install on the disk, it will start a virtual machine to perform various tasks such as partitionning, installation and bootloader installation.
```
