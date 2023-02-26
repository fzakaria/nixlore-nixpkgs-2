From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sun, 26 Feb 2023 13:42:35 +0000
Message-ID: <218441.rc1118088426@nixpkgs.nixlore.dev>
In-Reply-To: <218441@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1118088426
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -381,10 +381,7 @@ in
>      ];
>      boot.initrd.systemd.storePaths = [
>        "${config.boot.initrd.systemd.package}/lib/systemd/systemd-udevd"
> -      "${config.boot.initrd.systemd.package}/lib/udev/ata_id"
> -      "${config.boot.initrd.systemd.package}/lib/udev/cdrom_id"
> -      "${config.boot.initrd.systemd.package}/lib/udev/scsi_id"
> -      "${config.boot.initrd.systemd.package}/lib/udev/rules.d"
> +      "${config.boot.initrd.systemd.package}/lib/udev/"

I'm not yet sure whether this is needed. When the test is consistently passing, I'll remove this.
