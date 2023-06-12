From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] muchsync: set XAPIAN_CONFIG to fix cross compilation
Date: Mon, 12 Jun 2023 10:19:41 +0000
Message-ID: <237327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237327
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

When cross compiling, muchsync needs to be given an explicit location for Xapian; this commit does that.  Without it, cross compilation fails with:
```
> checking for xapian-config... no
> configure: error: Cannot find xapian-config
For full logs, run 'nix log /nix/store/gajxjvvi8mizb1zgahrnlcwpw2lapky7-muchsync-aarch64-unknown-linux-gnu-6.drv'.
```
###### Things done

- Built on platform(s)
  - [x] aarch64-linux (cross from `x86_64-linux`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237327
base-commit: 17b5b5488bc9410e8ace225279836c5b2e67be55
