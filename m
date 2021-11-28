From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "wireshark: add wrapGAppsHook fixing open/save GUI"
Date: Sun, 28 Nov 2021 09:47:04 +0000
Message-ID: <147680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147680
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#147592. This change was fixing something that was already fixed in master, but due to [a mistake](https://github.com/NixOS/nixpkgs/pull/147592#issuecomment-981054565) was still merged.

cc @Ma27 

(Also, it seems breaking the commit format for revert PRs [is](https://github.com/nixos/nixpkgs/commit/1cfecb636b1) [pretty](https://github.com/nixos/nixpkgs/commit/be2bc44d0e1) [common](https://github.com/nixos/nixpkgs/commit/2284d771dba))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147680
base-commit: 8874d30775f0b1a5c6d58423f2ec36d20154c58f
