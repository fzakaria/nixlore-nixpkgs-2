From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus-python build missing python3 during build
Date: Wed, 01 Dec 2021 20:56:10 +0000
Message-ID: <148195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148195
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix build github:nixos/nixpkgs/nixos-unstable#legacyPackages.x86_64-linux.python27Packages.dbus-python

### Expected behavior
Nix builds the derivation.

### Additional context
```
checking for python3... no
configure: error: Cannot find python3 in your system path
```
### Notify maintainers

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python27Packages.dbus-python
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148195
