From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Fri, 25 Dec 2020 20:15:16 +0000
Message-ID: <107594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Refer to the unversioned `llvmPackages` in `pkgs/stdenv/cross/default.nix` so that it can overriden via an overlay. As a prerequisite `llvmPackages` must be updated for consistency with the current cross LLVM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107594
base-commit: b6af78fdf5c1017ada336cc642684287945d24d5
