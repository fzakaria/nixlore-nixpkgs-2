From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is GRUB enabled by default?
Date: Sun, 01 May 2022 13:35:34 +0000
Message-ID: <171133.c1114240753@nixpkgs.nixlore.dev>
In-Reply-To: <171133@nixpkgs.nixlore.dev>
References: <171133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171133#issuecomment-1114240753
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think GRUB is enabled by default https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/system/boot/loader/grub/grub.nix#L101. Nixos-search might have some bug ....

Also, `nixos-generate-config` auto chooses a bootloader (https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/installer/tools/nixos-generate-config.pl#L625-L653). For me on a desktop, it chose systemd-boot.
