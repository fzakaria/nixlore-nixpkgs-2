From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: wire up new memtest efi binary into bootloaders
Date: Sat, 05 Nov 2022 09:26:37 +0000
Message-ID: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Memtest finally supports EFI, so we should wire that up instead of the proprietary memtest86+ in our EFI bootloaders like GRUB and systemd-boot.

Should we leave the option to use the proprietary one?

cc @cdepillabout @K900 @LunNova

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199663
