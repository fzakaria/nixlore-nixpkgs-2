From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use linux-libre kernel package?
Date: Sun, 03 Oct 2021 09:17:34 +0000
Message-ID: <140354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140354
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
I'm trying to use the linux-libre kernel in NixOS. What is the correct way to achieve this?

Setting `kernelPackages = pkgs.linuxPackages_libre;` results in:
```
error: attribute 'linuxPackages_libre' missing, at /etc/nixos/configuration.nix:65:22
```

Setting `kernelPackages = pkgs.linux-libre` in:
```
error: attribute 'extend' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/kernel.nix:40:31
```

`kernelPackages = pkgs.linuxKernel.packages.linux_libre;`:
```
error: attribute 'linuxKernel' missing, at /etc/nixos/configuration.nix:65:22
```

Still no luck :,(

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140354
