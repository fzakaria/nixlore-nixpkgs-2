From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Sat, 15 Apr 2023 20:35:16 +0000
Message-ID: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running pcloud from nixos-unstable crashes with a segmentation fault:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure 'github:nixos/nixpkgs/nixos-unstable#pcloud'
fish: Job 1, 'NIXPKGS_ALLOW_UNFREE=1 nix run …' terminated by signal SIGSEGV (Address boundary error)
```

The same build used to work before, so I guess there is an ABI incompatibility in one of the runtime dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226339
