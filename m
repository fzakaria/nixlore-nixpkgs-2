From: "cab" <cab404@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 0.65.2 -> 0.66.1
Date: Mon, 05 Sep 2022 15:10:11 +0000
Message-ID: <189868.patch.1f3937158bc5@nixpkgs.nixlore.dev>
In-Reply-To: <189868@nixpkgs.nixlore.dev>
References: <189868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189868/commits/1f3937158bc5ad156b3cbfe70374eabe94c45da3
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also pinned supplied nodejs version to 16_x
It does utilize local overlay-like structure to make it easier to
override node version, without getting actual overlays involved.

Co-authored-by: Yannik Rödel <1820447+yrd@users.noreply.github.com>
---
 pkgs/servers/web-apps/outline/default.nix |    4 +-
 pkgs/servers/web-apps/outline/yarn.lock   | 2159 +++++++++++----------
 pkgs/servers/web-apps/outline/yarn.nix    | 1536 ++++++++-------
 pkgs/top-level/all-packages.nix           |    6 +-
 4 files changed, 2006 insertions(+), 1699 deletions(-)

[nixlore: this patch is 295678 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
diff --git a/pkgs/servers/web-apps/outline/yarn.lock b/pkgs/servers/web-apps/outline/yarn.lock
diff --git a/pkgs/servers/web-apps/outline/yarn.nix b/pkgs/servers/web-apps/outline/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1f3937158bc5ad156b3cbfe70374eabe94c45da3.patch
