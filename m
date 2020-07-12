From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] diskonaut: 0.3.0 -> 0.9.0
Date: Sun, 12 Jul 2020 19:35:17 +0000
Message-ID: <93018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93018
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump diskonaut from 0.3.0 to 0.9.0

###### Motivation for this change
Diskonaut now measures file sizes consistently and tests can be run
without modification

discussion: https://github.com/imsnif/diskonaut/issues/50
tracking issue: https://github.com/imsnif/diskonaut/issues/56
implementation: https://github.com/imsnif/diskonaut/pull/66

###### Things done
- remove special handling for `checkPhase`
- tested on F2FS and EXT4

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93018
base-commit: e5ad886adf55e31e81aacf0ee0e98976b7b5e8f0
