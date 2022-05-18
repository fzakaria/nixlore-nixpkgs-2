From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Add mingwW64-llvm cross-system."
Date: Wed, 18 May 2022 11:51:21 +0000
Message-ID: <173487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173487
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#171418

The PR broke the [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html) rule in the release process.
It can be re-submitted in the next staging cycle.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173487
base-commit: 7456be85db41b32e0f3e2e7bd4371d4d4bd15816
