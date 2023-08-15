From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: extract GRUB EFI boot logic and offer systemd-boot as an alternative
Date: Tue, 15 Aug 2023 06:47:04 +0000
Message-ID: <246441.c1678495417@nixpkgs.nixlore.dev>
In-Reply-To: <246441@nixpkgs.nixlore.dev>
References: <246441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246441#issuecomment-1678495417
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm encountering this issue https://github.com/NixOS/nixpkgs/issues/245915 and I've tried to fix it with this PR and now I'm able to boot, however it gives me getting following [1] error on startup (in both qemu and actual machine booted from usb).

The config I'm trying to build is basically a copy of  [drduh/YubiKey-Guide#nixos](https://github.com/drduh/YubiKey-Guide#nixos) adapted for flakes and could be found in this [gist](https://gist.github.com/anpin/098b888ce266023d3a7a20e203567260) and it is using this [branch](https://github.com/anpin/nixpkgs/tree/next) with this PR merged into it. I'm out of my depth here and would appreciate any pointers, thanks in advance. 

[1]
![image](https://github.com/NixOS/nixpkgs/assets/6060545/5c15297e-78f5-4749-9e7f-13396a57d5b4)
