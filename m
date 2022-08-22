From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: 8.5.0 -> 8.6.0, bugfixes
Date: Mon, 22 Aug 2022 03:19:32 +0000
Message-ID: <187211.rc950981288@nixpkgs.nixlore.dev>
In-Reply-To: <187211.rc949048465@nixpkgs.nixlore.dev>
References: <187211@nixpkgs.nixlore.dev> <187211.rc949048465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187211#discussion_r950981288
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -282,7 +282,7 @@ in
>        setuid = true;
>        owner = "root";
>        group = "root";
> -      source = "/run/${dirName}/nix-helpers/qemu-bridge-helper";
> +      source = "${cfg.qemu.package}/libexec/qemu-bridge-helper";

Added a test. Not needed anymore. :smile_cat:
