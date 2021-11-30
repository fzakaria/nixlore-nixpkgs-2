From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zigbee2mqtt: 1.16.2 -> 1.22.1
Date: Tue, 30 Nov 2021 06:50:47 +0000
Message-ID: <147985.patch.eb7256ec87fb@nixpkgs.nixlore.dev>
In-Reply-To: <147985@nixpkgs.nixlore.dev>
References: <147985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147985/commits/eb7256ec87fbad9d53bf88bcd100fe0ece9cecc9
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch from npm to yarn for smaller derivation size
- disable application self update
- web interface is now working
---
 pkgs/servers/zigbee2mqtt/default.nix       |    62 +-
 pkgs/servers/zigbee2mqtt/node-env.nix      |   548 -
 pkgs/servers/zigbee2mqtt/node-packages.nix | 10093 -------------------
 pkgs/servers/zigbee2mqtt/node.nix          |    17 -
 pkgs/servers/zigbee2mqtt/package.json      |   104 +
 pkgs/servers/zigbee2mqtt/update.sh         |    35 +-
 pkgs/servers/zigbee2mqtt/yarn.lock         |  4975 +++++++++
 pkgs/servers/zigbee2mqtt/yarn.nix          |  5277 ++++++++++
 8 files changed, 10410 insertions(+), 10701 deletions(-)
 delete mode 100644 pkgs/servers/zigbee2mqtt/node-env.nix
 delete mode 100644 pkgs/servers/zigbee2mqtt/node-packages.nix
 delete mode 100644 pkgs/servers/zigbee2mqtt/node.nix
 create mode 100644 pkgs/servers/zigbee2mqtt/package.json
 create mode 100644 pkgs/servers/zigbee2mqtt/yarn.lock
 create mode 100644 pkgs/servers/zigbee2mqtt/yarn.nix

[nixlore: this patch is 879651 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
diff --git a/pkgs/servers/zigbee2mqtt/node-env.nix b/pkgs/servers/zigbee2mqtt/node-env.nix
diff --git a/pkgs/servers/zigbee2mqtt/node-packages.nix b/pkgs/servers/zigbee2mqtt/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
diff --git a/pkgs/servers/zigbee2mqtt/package.json b/pkgs/servers/zigbee2mqtt/package.json
diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh
diff --git a/pkgs/servers/zigbee2mqtt/yarn.lock b/pkgs/servers/zigbee2mqtt/yarn.lock
diff --git a/pkgs/servers/zigbee2mqtt/yarn.nix b/pkgs/servers/zigbee2mqtt/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/eb7256ec87fbad9d53bf88bcd100fe0ece9cecc9.patch
