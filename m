From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add notes on additional drivers or firmware
Date: Mon, 11 Apr 2022 20:01:31 +0000
Message-ID: <168306.rc847689527@nixpkgs.nixlore.dev>
In-Reply-To: <168306.patch.9ff1ab4037e2@nixpkgs.nixlore.dev>
References: <168306@nixpkgs.nixlore.dev> <168306.patch.9ff1ab4037e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168306#discussion_r847689527
X-GitHub-Login: roberth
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

You can't build without having a Nix installation at hand.
Maybe run Nix in Docker? https://nixos.org/manual/nix/stable/installation/installing-docker.html
