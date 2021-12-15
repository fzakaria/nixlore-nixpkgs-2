From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] influxdb2: 2.0.8 -> 2.1.1
Date: Wed, 15 Dec 2021 09:42:27 +0000
Message-ID: <150815.patch.67c59cc601d1@nixpkgs.nixlore.dev>
In-Reply-To: <150815@nixpkgs.nixlore.dev>
References: <150815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150815/commits/67c59cc601d1a8798c0229adc95a1156b11e92cd
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb2/default.nix      |    26 +-
 .../nosql/influxdb2/influx-ui-package.json    |   201 -
 .../nosql/influxdb2/influx-ui-yarndeps.nix    | 13389 ----------------
 .../nosql/influxdb2/update-influxdb2.sh       |    17 -
 4 files changed, 12 insertions(+), 13621 deletions(-)
 delete mode 100644 pkgs/servers/nosql/influxdb2/influx-ui-package.json
 delete mode 100644 pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix
 delete mode 100755 pkgs/servers/nosql/influxdb2/update-influxdb2.sh

[nixlore: this patch is 532376 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
diff --git a/pkgs/servers/nosql/influxdb2/influx-ui-package.json b/pkgs/servers/nosql/influxdb2/influx-ui-package.json
diff --git a/pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix b/pkgs/servers/nosql/influxdb2/influx-ui-yarndeps.nix
diff --git a/pkgs/servers/nosql/influxdb2/update-influxdb2.sh b/pkgs/servers/nosql/influxdb2/update-influxdb2.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/67c59cc601d1a8798c0229adc95a1156b11e92cd.patch
