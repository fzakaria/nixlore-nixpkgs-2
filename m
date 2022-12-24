From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Sat, 24 Dec 2022 18:16:17 +0000
Message-ID: <207038.rc1056860846@nixpkgs.nixlore.dev>
In-Reply-To: <207038.rc1056815814@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.rc1056815814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056860846
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,181 @@
> [...]
> +There are two operations mode for this function:
> +
> +- either, you want only a Nix store disk image, it can be done using `cptofs` without any virtual machine involved ;
> +- or, you want a full NixOS install on the disk, it will start a virtual machine to perform various tasks such as partitionning, installation and bootloader installation.
> +
> +When NixOS tests are running, this function gets called to generate potentially two kinds of disk images:
> +
> +- a Nix-store only disk image: useful when the test _do not need_ bootloader

I don't have good ideas to "extend it" extensively and suggest improving it incrementally. Feel free to suggest explanations :)
