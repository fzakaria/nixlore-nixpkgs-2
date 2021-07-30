From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vbox-image: add new option to set free space in image
Date: Fri, 30 Jul 2021 13:34:26 +0000
Message-ID: <131312.rc679929397@nixpkgs.nixlore.dev>
In-Reply-To: <131312.rc678627105@nixpkgs.nixlore.dev>
References: <131312@nixpkgs.nixlore.dev> <131312.rc678627105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131312#discussion_r679929397
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -18,6 +18,13 @@ in {
>            The size of the VirtualBox base image in MiB.
>          '';
>        };
> +      baseImageFreeSpace = mkOption {

well baseImageSize is the imagesize of the image. which is currently "auto" so it is as big as it needs to be to fit everything inside. I guess there should be no significance. since the baseImageSize was 50 * 1024 before.
