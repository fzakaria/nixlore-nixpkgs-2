From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uptime-kuma: init at 1.18.5
Date: Mon, 05 Sep 2022 05:46:40 +0000
Message-ID: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
In-Reply-To: <189807@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807/commits/cde1b1b3d0785472bcd5361ea66643175bc5ce28
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/uptime-kuma/.npmrc    |     1 +
 .../monitoring/uptime-kuma/composition.nix    |    17 +
 .../monitoring/uptime-kuma/default.nix        |    68 +
 .../fix-database-permissions.patch            |    12 +
 .../monitoring/uptime-kuma/node-env.nix       |   598 +
 .../monitoring/uptime-kuma/node-packages.nix  |  4777 +++
 .../monitoring/uptime-kuma/package-lock.json  | 29127 ++++++++++++++++
 .../monitoring/uptime-kuma/package.json       |   170 +
 pkgs/servers/monitoring/uptime-kuma/update.sh |    29 +
 pkgs/top-level/all-packages.nix               |     2 +
 10 files changed, 34801 insertions(+)
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/.npmrc
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/composition.nix
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/default.nix
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/fix-database-permissions.patch
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/node-env.nix
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/node-packages.nix
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/package-lock.json
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/package.json
 create mode 100644 pkgs/servers/monitoring/uptime-kuma/update.sh

[nixlore: this patch is 1595967 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/uptime-kuma/.npmrc b/pkgs/servers/monitoring/uptime-kuma/.npmrc
diff --git a/pkgs/servers/monitoring/uptime-kuma/composition.nix b/pkgs/servers/monitoring/uptime-kuma/composition.nix
diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
diff --git a/pkgs/servers/monitoring/uptime-kuma/fix-database-permissions.patch b/pkgs/servers/monitoring/uptime-kuma/fix-database-permissions.patch
diff --git a/pkgs/servers/monitoring/uptime-kuma/node-env.nix b/pkgs/servers/monitoring/uptime-kuma/node-env.nix
diff --git a/pkgs/servers/monitoring/uptime-kuma/node-packages.nix b/pkgs/servers/monitoring/uptime-kuma/node-packages.nix
diff --git a/pkgs/servers/monitoring/uptime-kuma/package-lock.json b/pkgs/servers/monitoring/uptime-kuma/package-lock.json
diff --git a/pkgs/servers/monitoring/uptime-kuma/package.json b/pkgs/servers/monitoring/uptime-kuma/package.json
diff --git a/pkgs/servers/monitoring/uptime-kuma/update.sh b/pkgs/servers/monitoring/uptime-kuma/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cde1b1b3d0785472bcd5361ea66643175bc5ce28.patch
