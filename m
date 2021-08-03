From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Tue, 03 Aug 2021 23:10:35 +0000
Message-ID: <132583.rc682160027@nixpkgs.nixlore.dev>
In-Reply-To: <132583.patch.9e42d02047fe@nixpkgs.nixlore.dev>
References: <132583@nixpkgs.nixlore.dev> <132583.patch.9e42d02047fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583#discussion_r682160027
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
> @@ -30,6 +30,11 @@ with lib;
>    # Add Memtest86+ to the CD.
>    boot.loader.grub.memtest86.enable = true;
>  
> +  # On a fresh machine, before formatting, an installation
> +  # media cannot tolerate a host config defined file system layout

Kind of unclear in this context that we're overriding a full fledged normal host config. Reader may not look up `mkImageMediaOverride`.

It's unnatural in English to start a sentence with location and time. These almost always go at the end of the sentence. I had trouble parsing the subject `an installation media` here.
