From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Revert_"docutils:_0.19_=E2=86=92_0.20.1"?=
Date: Wed, 16 Aug 2023 03:14:06 +0000
Message-ID: <249446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249446
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#243078

Unfortunately
- Sphinx 5.3.0 does not support docutils >= 0.20;
- Sphinx 7.1.2 (the most recent) needs some heavy patching;

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249446
base-commit: e7ced4364bf861caaf1296bbdfd5fc46b49503e0
