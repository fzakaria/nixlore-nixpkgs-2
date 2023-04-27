From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-wifi-hotspot: Fix desktop file path
Date: Thu, 27 Apr 2023 15:54:07 +0000
Message-ID: <228375.c1525941839@nixpkgs.nixlore.dev>
In-Reply-To: <228375@nixpkgs.nixlore.dev>
References: <228375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228375#issuecomment-1525941839
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, fixes https://github.com/NixOS/nixpkgs/issues/228119 and https://github.com/NixOS/nixpkgs/issues/228120
I don't even need the option `security.polkit.enable`, it is apparently already
```
Defined by:
[
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/networking/networkmanager.nix"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/hardware/udisks2.nix"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/hardware/fwupd.nix"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/desktops/flatpak.nix"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/security/rtkit.nix"
]
```

Thank you onny for the quick PR
