From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Wed, 10 Mar 2021 15:30:17 +0000
Message-ID: <115590.rc591621880@nixpkgs.nixlore.dev>
In-Reply-To: <115590.rc590711818@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.rc590711818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r591621880
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -84,6 +84,7 @@ let
>        # Kernel module loading.
>        "systemd-modules-load.service"
>        "kmod-static-nodes.service"
> +      "modprobe@.service"

Yeah, but merged in a different PR.
