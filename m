From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb2: init at v2.0.2
Date: Mon, 23 Nov 2020 22:57:28 +0000
Message-ID: <104717.patch.55f8d6f44bcb@nixpkgs.nixlore.dev>
In-Reply-To: <104717@nixpkgs.nixlore.dev>
References: <104717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104717/commits/55f8d6f44bcb9429b2bde90ddabd31f98846bd99
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Anderson <dave@natulte.net>
---
 pkgs/servers/nosql/influxdb2/default.nix      |   128 +
 .../nosql/influxdb2/influx-ui-package.json    |   200 +
 .../nosql/influxdb2/influx-ui-yarndeps.nix    | 13389 ++++++++++++++++
 .../nosql/influxdb2/update-influxdb2.sh       |    17 +
 pkgs/top-level/all-packages.nix               |     1 +
 5 files changed, 13735 insertions(+)
 create mode 100644 pkgs/servers/nosql/influxdb2/default.nix
 create mode 100644 pkgs/servers/nosql/influxdb2/influx-ui-package.json
 create mode 100644 pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix
 create mode 100755 pkgs/servers/nosql/influxdb2/update-influxdb2.sh

[nixlore: this patch is 534113 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
diff --git a/pkgs/servers/nosql/influxdb2/influx-ui-package.json b/pkgs/servers/nosql/influxdb2/influx-ui-package.json
diff --git a/pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix b/pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix
diff --git a/pkgs/servers/nosql/influxdb2/update-influxdb2.sh b/pkgs/servers/nosql/influxdb2/update-influxdb2.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/55f8d6f44bcb9429b2bde90ddabd31f98846bd99.patch
