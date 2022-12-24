From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Sat, 24 Dec 2022 18:16:42 +0000
Message-ID: <207038.rc1056860876@nixpkgs.nixlore.dev>
In-Reply-To: <207038.rc1056429523@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.rc1056429523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056860876
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,181 @@
> [...]
> +When NixOS tests are running, this function gets called to generate potentially two kinds of disk images:
> +
> +- a Nix-store only disk image: useful when the test _do not need_ bootloader
> +- a full-fledged NixOS installation disk image: useful when the test _do need_ to test the bootloader
> +
> +## Features
> +
> +- whether to produce a Nix-store only image or not, **this can be incompatible with other options**

As Nix Store only has non-features, I did a common / full NixOS sections.
