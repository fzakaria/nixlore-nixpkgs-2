From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: wire up new memtest efi binary into bootloaders
Date: Fri, 20 Jan 2023 18:35:37 +0000
Message-ID: <199663.c1398784372@nixpkgs.nixlore.dev>
In-Reply-To: <199663@nixpkgs.nixlore.dev>
References: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663#issuecomment-1398784372
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The efi file is working on my system but I haven't been launching it with systemd-boot, I use refind.

Not sure if there could be a difference there?

Here's the module I use to keep it up to date in the EFI partition for refind to find: https://github.com/LunNova/nixos-configs/blob/133085669716f86932fb102d1aa5b79a45e7d6d1/modules/exported/efi-tools.nix
