From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yabridge 32-bit bitbridge support
Date: Fri, 06 Aug 2021 20:39:18 +0000
Message-ID: <132935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132935
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of [yabridge packaged](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/audio/yabridge/default.nix) doesn't build support for the bitbridge that allows for running 32 bit VST plugins. Information on building that is on the [project README](https://github.com/robbert-vdh/yabridge#32-bit-bitbridge).
Basically, what's necessary is to make sure that the 32 bit versions of `boost` and `libxcb` are installed, and adding a meson flag.
It didn't end up being that simple when I tried adding it myself by just adding the 32 bit dependencies to buildInputs and the meson flag; I got a vague error about meson being unable to find boost_filesystem.

paging the maintainer of the package: @kira-bruneau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132935
