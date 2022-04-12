From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add notes on additional drivers or firmware
Date: Tue, 12 Apr 2022 10:28:16 +0000
Message-ID: <168306.rc848274098@nixpkgs.nixlore.dev>
In-Reply-To: <168306.rc847689527@nixpkgs.nixlore.dev>
References: <168306@nixpkgs.nixlore.dev> <168306.rc847689527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168306#discussion_r848274098
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/building-nixos.chapter.md b/nixos/doc/manual/development/building-nixos.chapter.md
> @@ -30,6 +30,37 @@ To check the content of an ISO image, mount it like so:
> [...]
>  ```
>  
> +## Notes on additional drivers or firmware {#sec-building-image-drivers}
> +
> +If you need additional (non-distributable) drivers or firmware in the
> +installer, might want to need to extend these configurations.
> +
> +For example, to build the GNOME graphical installer ISO, but with support for

This only describes how to build a NixOS installer, and assumes you can invoke Nix somehow.

How to get to this point should probably be described in other parts of the manual.

We might want to add a section "building your own installer" to `nixos/doc/manual/installation/obtaining.chapter.md`, that'll link to the Nix manual (that hopefully describes how to get Nix?)

WDYT?
