From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Fri, 23 Dec 2022 15:45:02 +0000
Message-ID: <207038.rc1056431246@nixpkgs.nixlore.dev>
In-Reply-To: <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056431246
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,181 @@
> [...]
> +- a `/etc/nixpkgs/nixos/configuration.nix` can be provided through `configFile`, incompatible with a Nix-store only image
> +- arbitrary code can be executed after the VM has finished its operations with `postVM`
> +- the current nixpkgs can be realized as a channel in the disk image, which will change the hash of the image when the sources are updated
> +- additional store paths can be provided through `additionalPaths`
> +
> +Images are **NOT** deterministic, please do not hesitate to try to fix this, source of determinisms are (not exhaustive) :
> +
> +- bootloader installation have timestamps ;

You sometimes use `;` at the end of list items, sometimes not. This should be consistent with the rest of the documentation.
