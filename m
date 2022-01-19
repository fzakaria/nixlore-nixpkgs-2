From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antennas: unstable-2021-01-21 -> 4.1.0
Date: Wed, 19 Jan 2022 06:50:03 +0000
Message-ID: <155560.patch.1c33846ae97e@nixpkgs.nixlore.dev>
In-Reply-To: <155560@nixpkgs.nixlore.dev>
References: <155560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155560/commits/1c33846ae97ee27c57a977641bf3a7c961335c82
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version is released to npm so we build it from there.
---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 3366 +++++++++--------
 pkgs/servers/antennas/default.nix             |   34 -
 pkgs/servers/antennas/package.json            |   20 -
 pkgs/servers/antennas/yarn.lock               |  703 ----
 pkgs/servers/antennas/yarn.nix                |  997 -----
 pkgs/top-level/all-packages.nix               |    2 +-
 7 files changed, 1754 insertions(+), 3369 deletions(-)
 delete mode 100644 pkgs/servers/antennas/default.nix
 delete mode 100644 pkgs/servers/antennas/package.json
 delete mode 100644 pkgs/servers/antennas/yarn.lock
 delete mode 100644 pkgs/servers/antennas/yarn.nix

[nixlore: this patch is 393456 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/servers/antennas/default.nix b/pkgs/servers/antennas/default.nix
diff --git a/pkgs/servers/antennas/package.json b/pkgs/servers/antennas/package.json
diff --git a/pkgs/servers/antennas/yarn.lock b/pkgs/servers/antennas/yarn.lock
diff --git a/pkgs/servers/antennas/yarn.nix b/pkgs/servers/antennas/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1c33846ae97ee27c57a977641bf3a7c961335c82.patch
