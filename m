From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: build from source
Date: Sat, 09 Jul 2022 00:45:44 +0000
Message-ID: <180798.patch.baed548bcf90@nixpkgs.nixlore.dev>
In-Reply-To: <180798@nixpkgs.nixlore.dev>
References: <180798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180798/commits/baed548bcf906f628e5094fb33b017181118e818
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/navidrome/default.nix       |    79 +-
 pkgs/servers/misc/navidrome/ui/default.nix    |    27 +
 .../misc/navidrome/ui/node-composition.nix    |    17 +
 pkgs/servers/misc/navidrome/ui/node-env.nix   |   598 +
 .../misc/navidrome/ui/node-packages.nix       | 17045 ++++++++++++++++
 pkgs/servers/misc/navidrome/update.nix        |    28 +
 6 files changed, 17765 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/servers/misc/navidrome/ui/default.nix
 create mode 100644 pkgs/servers/misc/navidrome/ui/node-composition.nix
 create mode 100644 pkgs/servers/misc/navidrome/ui/node-env.nix
 create mode 100644 pkgs/servers/misc/navidrome/ui/node-packages.nix
 create mode 100644 pkgs/servers/misc/navidrome/update.nix

[nixlore: this patch is 700464 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
diff --git a/pkgs/servers/misc/navidrome/ui/default.nix b/pkgs/servers/misc/navidrome/ui/default.nix
diff --git a/pkgs/servers/misc/navidrome/ui/node-composition.nix b/pkgs/servers/misc/navidrome/ui/node-composition.nix
diff --git a/pkgs/servers/misc/navidrome/ui/node-env.nix b/pkgs/servers/misc/navidrome/ui/node-env.nix
diff --git a/pkgs/servers/misc/navidrome/ui/node-packages.nix b/pkgs/servers/misc/navidrome/ui/node-packages.nix
diff --git a/pkgs/servers/misc/navidrome/update.nix b/pkgs/servers/misc/navidrome/update.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/baed548bcf906f628e5094fb33b017181118e818.patch
