From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypy3Packages.bootstrapped-pip fails to build
Date: Wed, 15 Dec 2021 10:02:04 +0000
Message-ID: <150818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150818
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix-build -A pypy3Packages.bootstrapped-pip https://github.com/nixos/nixpkgs/archive/977810ca505c4aed35e99f11de0d3d86a0e6c425.tar.gz` fails when building the wheel for pip. (Building the wheel for wheel succeeds.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A pypy3Packages.bootstrapped-pip https://github.com/nixos/nixpkgs/archive/977810ca505c4aed35e99f11de0d3d86a0e6c425.tar.gz`

### Expected behavior
Build succeeds as it does for regular Python:
`nix-build -A python3Packages.bootstrapped-pip https://github.com/nixos/nixpkgs/archive/977810ca505c4aed35e99f11de0d3d86a0e6c425.tar.gz`

### Notify maintainers
@FRidh @domenkozar (there are no maintainers given)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150818
