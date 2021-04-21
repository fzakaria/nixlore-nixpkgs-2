From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-terminal doesn't reliably refresh
Date: Wed, 21 Apr 2021 12:09:03 +0000
Message-ID: <120050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120050
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gnome-terminal often fails to refresh on nixos-unstable with nvidia drivers

**To Reproduce**
Steps to reproduce the behavior:
1. Install nixos-unstable with `boot.kernelPackages = pkgs.linuxPackages_latest` (currently, kernel 5.11.13), gnome/gdm, and nvidia drivers
2. Attempt to use e.g. nvim, but sometimes even `nix repl`, in gnome-terminal
3. The terminal will frequently display stale buffers, making e.g. editing files nearly impossible.

**Expected behavior**
The terminal display reflects the current state of the terminal application/terminal buffer

**Screenshots**

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@baracoder (nvidia_x11)
@hedning
@jtojnar
@worldofpeace
@dasj19

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120050
