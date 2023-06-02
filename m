From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Linux (RISCV)
Date: Fri, 02 Jun 2023 05:50:26 +0000
Message-ID: <235526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235526
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
TBD

### Build log

```
[gangaram@nixos-ssrc0:~/workspace/deploy/ghaf]$ nix build .#packages.riscv64-linux.mpfs-icicle-kit-release --allow-dirty
warning: Git tree '/home/gangaram/workspace/deploy/ghaf' is dirty
error: cycle detected in build of '/nix/store/72x8qcddsn9bvy8sx4gwpyskwc3kbgc9-linux-riscv64-unknown-linux-gnu-5.15.92-hardened1.drv' in the references of output 'dev' from output 'out'

[gangaram@nixos-ssrc0:~/workspace/deploy/ghaf]$
```

### Additional context

Trying to build a sd image for Microchip Icicle kit (RISCV64) platform. I see above error with nixpkgs 23.05, when I switch to 22.11 it works fine. No other changes in my flake.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235526
