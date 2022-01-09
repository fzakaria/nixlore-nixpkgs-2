From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.liquidtux: set meta.broken
Date: Sun, 09 Jan 2022 19:27:37 +0000
Message-ID: <154179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154179
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids Hydra (and others) attempting builds that would fail.
https://github.com/NixOS/nixpkgs/pull/150997#issuecomment-998686413

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154179
base-commit: 2ac65dd85b7fbe81b88e3c2a80d351aba4c4a9d8
