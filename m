From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "zigbee2mqtt: 1.16.2 -> 1.18.2"
Date: Sat, 03 Apr 2021 12:59:19 +0000
Message-ID: <118400.patch.43f471964941@nixpkgs.nixlore.dev>
In-Reply-To: <118400@nixpkgs.nixlore.dev>
References: <118400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118400/commits/43f471964941c180ce3f1e69845da498be18d4ca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2aab826896a45b057bc76475a753b93650b034f9.

Likely cause of the unexpected EOF during the latest hydra evaluation
of trunk-combined.
---
 pkgs/servers/zigbee2mqtt/default.nix       |    4 +-
 pkgs/servers/zigbee2mqtt/node-packages.nix | 4363 ++++++--------------
 pkgs/servers/zigbee2mqtt/node.nix          |   10 +-
 3 files changed, 1349 insertions(+), 3028 deletions(-)

[nixlore: this patch is 315466 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
diff --git a/pkgs/servers/zigbee2mqtt/node-packages.nix b/pkgs/servers/zigbee2mqtt/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/43f471964941c180ce3f1e69845da498be18d4ca.patch
