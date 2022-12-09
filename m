From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] heroic: 2.4.3 -> 2.5.2
Date: Fri, 09 Dec 2022 18:21:20 +0000
Message-ID: <205347.patch.04ba2aaf83d2@nixpkgs.nixlore.dev>
In-Reply-To: <205347@nixpkgs.nixlore.dev>
References: <205347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205347/commits/04ba2aaf83d2c1663f8f94cdb79248b979bb6497
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changes to build system required changes to the postBuild and
postInstall phases.

Add passthru.updateScript for future updates.
---
 pkgs/games/heroic/default.nix  |    20 +-
 pkgs/games/heroic/package.json |    88 +-
 pkgs/games/heroic/yarn.lock    |  8448 ++++++----------------
 pkgs/games/heroic/yarn.nix     | 12056 +++++++++++--------------------
 4 files changed, 6465 insertions(+), 14147 deletions(-)

[nixlore: this patch is 1456042 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
diff --git a/pkgs/games/heroic/package.json b/pkgs/games/heroic/package.json
diff --git a/pkgs/games/heroic/yarn.lock b/pkgs/games/heroic/yarn.lock
diff --git a/pkgs/games/heroic/yarn.nix b/pkgs/games/heroic/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/04ba2aaf83d2c1663f8f94cdb79248b979bb6497.patch
