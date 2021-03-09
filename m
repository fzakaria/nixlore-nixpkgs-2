From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 20:54:09 +0000
Message-ID: <115590.rc590711818@nixpkgs.nixlore.dev>
In-Reply-To: <115590.r607984082@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.r607984082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590711818
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -84,6 +84,7 @@ let
>        # Kernel module loading.
>        "systemd-modules-load.service"
>        "kmod-static-nodes.service"
> +      "modprobe@.service"

Is this actually needed?
