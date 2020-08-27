From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable is blocked because of failing luks-format1 test
Date: Thu, 27 Aug 2020 15:08:15 +0000
Message-ID: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.luksroot.x86_64-linux
https://hydra.nixos.org/build/126074627
https://hydra.nixos.org/build/126074627/nixlog/1

### Steps to reproduce

```
nix-build nixos/tests/installer.nix -A luksroot-format1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96479
