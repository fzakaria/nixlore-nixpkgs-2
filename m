From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vbox-image: add new option to set free space in image
Date: Wed, 28 Jul 2021 20:25:35 +0000
Message-ID: <131312.rc678627105@nixpkgs.nixlore.dev>
In-Reply-To: <131312.patch.a6700d75f38c@nixpkgs.nixlore.dev>
References: <131312@nixpkgs.nixlore.dev> <131312.patch.a6700d75f38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131312#discussion_r678627105
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -18,6 +18,13 @@ in {
>            The size of the VirtualBox base image in MiB.
>          '';
>        };
> +      baseImageFreeSpace = mkOption {

If this is the free space, what is `baseImageSize`? What significance do those 50GiB have on the end result?
