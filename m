From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "firejail: 0.9.70 -> 0.9.72"
Date: Sun, 12 Feb 2023 13:10:38 +0000
Message-ID: <215983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215983
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#211245

Unfortunately the firejail update breaks compatibility with the wrappedBinaries option of the NixOS firejail module as mentioned in this comment https://github.com/NixOS/nixpkgs/pull/211245#issuecomment-1407447976

Need to fix or investigate this in a separate PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215983
base-commit: 21f23dd537d996ea64b695cb97c53d0331bf5752
