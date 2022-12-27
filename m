From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uptime-kuma: 1.18.5 -> 1.19.2
Date: Tue, 27 Dec 2022 04:20:56 +0000
Message-ID: <207917.patch.be34feecc4c4@nixpkgs.nixlore.dev>
In-Reply-To: <207917@nixpkgs.nixlore.dev>
References: <207917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207917/commits/be34feecc4c41fe8118939971999a2a2184d07e4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/uptime-kuma/default.nix        |     6 +-
 .../monitoring/uptime-kuma/node-env.nix       |   106 +-
 .../monitoring/uptime-kuma/node-packages.nix  |   971 +-
 .../monitoring/uptime-kuma/package-lock.json  | 29127 ----------------
 .../monitoring/uptime-kuma/package.json       |    21 +-
 pkgs/servers/monitoring/uptime-kuma/update.sh |     5 +-
 6 files changed, 757 insertions(+), 29479 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/uptime-kuma/package-lock.json
 mode change 100644 => 100755 pkgs/servers/monitoring/uptime-kuma/update.sh

[nixlore: this patch is 1460177 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
diff --git a/pkgs/servers/monitoring/uptime-kuma/node-env.nix b/pkgs/servers/monitoring/uptime-kuma/node-env.nix
diff --git a/pkgs/servers/monitoring/uptime-kuma/node-packages.nix b/pkgs/servers/monitoring/uptime-kuma/node-packages.nix
diff --git a/pkgs/servers/monitoring/uptime-kuma/package-lock.json b/pkgs/servers/monitoring/uptime-kuma/package-lock.json
diff --git a/pkgs/servers/monitoring/uptime-kuma/package.json b/pkgs/servers/monitoring/uptime-kuma/package.json
diff --git a/pkgs/servers/monitoring/uptime-kuma/update.sh b/pkgs/servers/monitoring/uptime-kuma/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/be34feecc4c41fe8118939971999a2a2184d07e4.patch
