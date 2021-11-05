From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nfs.simple and containers-imperative tests are broken
Date: Fri, 05 Nov 2021 03:14:07 +0000
Message-ID: <144694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144694
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build -L -f nixos/tests/containers-imperative.nix`
or
1. `nix build -L -f nixos/tests/nfs/simple.nix`

Tests will run forever

### Expected behavior
Tests run

### Additional context

Failure was introduced in 1640359f333d8af40bf1f3e7961943ea04c6d1a1 according to my bisection.
### Notify maintainers

@dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144694
