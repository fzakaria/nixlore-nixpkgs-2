From: "Brobeast" <Brobeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot find a GRUB drive for /dev/sda1. Check your device.map.
Date: Thu, 20 Apr 2023 16:07:34 +0000
Message-ID: <227296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227296
X-GitHub-Login: Brobeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


hello guys, I can't change my boot loader from systemd to grub in nixos and have the following errors

/nix/store/b9lyl6cn5r3gwkhkzgbrsiaff1haq1k8-grub-2.06/sbin/grub-install: error: cannot find a GRUB drive for /dev/sda1. Check your device.map.
/nix/store/q3xj7v453vy78vrs4sz3w6lhy753pl3z-install-grub.pl: installation of GRUB EFI into /boot failed: No such file or directory
warning: error(s) occurred while switching to the new configuration

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227296
