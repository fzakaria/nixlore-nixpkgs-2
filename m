From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "grub2: Properly disable zfs by default"
Date: Sat, 17 Apr 2021 13:30:46 +0000
Message-ID: <119708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119708
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#99386

Probably not really worth it and [it breaks peoples config without updating it](https://github.com/NixOS/nixpkgs/pull/99386#issuecomment-798813567). https://github.com/NixOS/nixpkgs/pull/117071 tries to fix that but seems like it won't be merged soon.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119708
base-commit: 72d6fa9bf20d7e6b8c6538c09e4608916b3462c2
