From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Sat, 24 Dec 2022 11:52:04 +0000
Message-ID: <207038.rc1056805578@nixpkgs.nixlore.dev>
In-Reply-To: <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056805578
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,181 @@
> [...]
> +- run `nixos-install` in a temporary folder
> +- transfer from the temporary store the additional paths registered to the installed NixOS
> +- do fancy computations for the size of the disk image based on the apparent size of the root folder
> +- partition the disk image using the corresponding script according to the partition table type
> +- format the partitions if needed
> +- use `cptofs` (LKL tool) to copy the root folder inside the disk image
> +
> +At this step, the disk image contains already the Nix store, it only needs to be converted to the desired format to be used.

```suggestion
At this step, the disk image already contains the Nix store, it now only needs to be converted to the desired format.
```
