From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsCross.aarch64-multiplatform.nix-info` fails to patch the bash shebang
Date: Wed, 15 Feb 2023 11:18:33 +0000
Message-ID: <216469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216469
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nix-info` built by `pkgsCross.aarch64-multiplatform.nix-info` fails to patch the shebang.

### Steps To Reproduce
Steps to reproduce the behavior:
1. cat $(nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.nix-info)/bin/nix-info | grep '#!'

### Expected behavior
Build should patch the shebang and the binary should work.

---

Note that I have a couple other binaries on the system that are like that. Should I report them all 1-by-1 per issue or rather just create an issue that aggregates all of them in a single place?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216469
