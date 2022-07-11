From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/top-level: do not forbid cross-builds from powerpc64le
Date: Mon, 11 Jul 2022 20:25:56 +0000
Message-ID: <181158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181158
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit tells nixpkgs that it's okay to attempt cross-compiles from powerpc64le.  These machines are exceptionally fast, they're great for doing large builds.

###### Things done

- Built on platform(s)
  - [X] powerpc64le-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181158
base-commit: 20390cad8a470ba2fffe95524db0a308384f70c0
