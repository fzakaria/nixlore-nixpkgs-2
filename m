From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxd: called with unexpected argument 'nftablesSupport'
Date: Wed, 03 Nov 2021 11:17:39 +0000
Message-ID: <144420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144420
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Rebuilding my system with a more recent nixos-unstable, I get:

```
error: anonymous function at /home/aengelen/nixpkgs/pkgs/tools/admin/lxd/default.nix:1:1 called with unexpected argument 'nftablesSupport'
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable lxc and lxd in /etc/nixos/configuration.nix
2. set nixpkgs to nixos-unstable (as of b67e752c29f18a0ca5534a07661366d6a2c2e649)
3. `nixos-rebuild switch`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144420
