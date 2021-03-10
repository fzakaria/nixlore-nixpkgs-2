From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage-1: make cpio quiet
Date: Wed, 10 Mar 2021 16:53:53 +0000
Message-ID: <115792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115792
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of `cpio` without the `--quiet` flag in `append-initrd-secrets` generates a lot of noise during bootloader installation:

```
building the system configuration...
updating GRUB 2 menu...
2 blocks
2 blocks
2 blocks
2 blocks
2 blocks
2 blocks
2 blocks
```

This PR adds the flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115792
base-commit: bbf48b46454731b620d9784800cfbfae0e153885
