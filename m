From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Name initrd-secrets by system, not by initrd
Date: Sat, 21 Jan 2023 18:24:36 +0000
Message-ID: <209156.c1399305609@nixpkgs.nixlore.dev>
In-Reply-To: <209156@nixpkgs.nixlore.dev>
References: <209156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209156#issuecomment-1399305609
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should do the same change in systemd-boot, which is the only other bootloader that sets `supportsInitrdSecrets = true`. The script is in
```
nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
```
