From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-enter cannot be used reliably
Date: Wed, 05 Apr 2023 15:12:43 +0000
Message-ID: <224830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224830
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nixos-enter` is an important tool to repair / debug NixOS systems externally.

Alas, since Nix 2.11 (and probably before for other reasons on other things), it is not reliable and cannot be used without extensive Nix knowledge to workaround its quirks.

### Steps To Reproduce
Steps to reproduce the behavior:

1. `nixos-enter --root /mnt`
2. Run any `nix`-related commands
3. Experiment an "in-chroot" but "unpivoted from /mnt" situation

### Expected behavior

`nix` should work as expected **at least**, I am not talking about systemd-related stuff.

### Notify maintainers

`nixos-install-tools` has no maintainers.

see https://github.com/NixOS/nix/issues/7602

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224830
