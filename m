From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-bootstrap-tools-cross: enable Hydra builds of mips32el bootstrap-files
Date: Wed, 29 Jun 2022 21:48:45 +0000
Message-ID: <179628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179628
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that Hydra builds of the mips64el bootstrap-files [are succeeding](https://hydra.nixos.org/build/180844367) and the MIPS patchelf fix [is merged](https://github.com/NixOS/nixpkgs/pull/178207), mips32el is the next low-hanging fruit.  Mips32 accounts for the vast majority of OpenWRT hardware out there.

~~Will undraftify as soon as my verification build finishes.~~ Verified.

###### Description of changes

This one-line commit will cause Hydra to build a bootstrap-files tarball for 32-bit little-endian MIPS.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179628
base-commit: caf02e14aba904f582d401f7368e6ec66697fc81
