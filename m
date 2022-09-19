From: "Kartik Gokte" <ksgokte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] karma: init at 0.108
Date: Mon, 19 Sep 2022 13:30:48 +0000
Message-ID: <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
In-Reply-To: <191922@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922/commits/2349e39ee4891a1a26c43e0c0b759e5cc52a48fe
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/karma/default.nix     |    86 +
 .../monitoring/karma/generate-dependencies.sh |    30 +
 .../monitoring/karma/node-composition.nix     |    17 +
 pkgs/servers/monitoring/karma/node-env.nix    |   686 +
 .../monitoring/karma/node-packages.nix        | 21059 ++++++++++++++++
 pkgs/servers/monitoring/karma/package.json    |   138 +
 pkgs/top-level/all-packages.nix               |     2 +
 7 files changed, 22018 insertions(+)
 create mode 100644 pkgs/servers/monitoring/karma/default.nix
 create mode 100755 pkgs/servers/monitoring/karma/generate-dependencies.sh
 create mode 100644 pkgs/servers/monitoring/karma/node-composition.nix
 create mode 100644 pkgs/servers/monitoring/karma/node-env.nix
 create mode 100644 pkgs/servers/monitoring/karma/node-packages.nix
 create mode 100644 pkgs/servers/monitoring/karma/package.json

[nixlore: this patch is 890353 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
diff --git a/pkgs/servers/monitoring/karma/generate-dependencies.sh b/pkgs/servers/monitoring/karma/generate-dependencies.sh
diff --git a/pkgs/servers/monitoring/karma/node-composition.nix b/pkgs/servers/monitoring/karma/node-composition.nix
diff --git a/pkgs/servers/monitoring/karma/node-env.nix b/pkgs/servers/monitoring/karma/node-env.nix
diff --git a/pkgs/servers/monitoring/karma/node-packages.nix b/pkgs/servers/monitoring/karma/node-packages.nix
diff --git a/pkgs/servers/monitoring/karma/package.json b/pkgs/servers/monitoring/karma/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2349e39ee4891a1a26c43e0c0b759e5cc52a48fe.patch
