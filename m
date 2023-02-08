From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] SDL2: 2.24.2 -> 2.26.3
Date: Wed, 08 Feb 2023 13:57:47 +0000
Message-ID: <215310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215310
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2: 2.24.2 -> 2.26.3

Release: https://github.com/libsdl-org/SDL/releases/tag/release-2.26.3

Diff: https://github.com/libsdl-org/SDL/compare/release-2.24.2...release-2.26.3

Downstream builds:
* webkitgtk: builds fine.
* pygame: breaks (and it's downstream dependencies).
  - *new release* pygame `2.1.3` is available upstream, but patching is necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215310
base-commit: 5483266774bf28f587c1295c4c971e2cd79ac064
