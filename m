From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create boot.loader.systemd-boot.rebootForBitlocker option
Date: Sat, 24 Aug 2024 15:57:38 +0000
Message-ID: <253260.c2308438649@nixpkgs.nixlore.dev>
In-Reply-To: <253260@nixpkgs.nixlore.dev>
References: <253260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253260#issuecomment-2308438649
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, didn't get round to this. I have updated to latest 24.05, but I get the same error (despite updating `systemd-boot` with `--install-bootloader`) I had before with the `reboot-for-bitlocker yes` option set manually.

I'll open a bug report in a moment.

The output I see is:

```
$ sudo nixos-rebuild boot

building the system configuration... /boot/efi/NIXOS/loader/loader.conf:3: Unknown line 'reboot-for-bitlocker', ignoring.
```
