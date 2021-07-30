From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: generate reproducible .pyc files
Date: Fri, 30 Jul 2021 08:27:37 +0000
Message-ID: <132037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132037
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When https://nixpk.gs/pr-tracker.html?pr=120858 makes it to nixos-unstable, we expect the python3 package might become unreproducible again: there were some successful rebuilds reported in #120858 , but we expect to still be affected by the upstream problem at https://bugs.python.org/issue37596 .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132037
