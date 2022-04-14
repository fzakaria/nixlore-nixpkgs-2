From: "Julien Pivotto" <roidelapluie@o11y.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: 2.30.3 -> 2.35.0
Date: Thu, 14 Apr 2022 20:37:09 +0000
Message-ID: <168706.patch.c6fae8bb0e34@nixpkgs.nixlore.dev>
In-Reply-To: <168706@nixpkgs.nixlore.dev>
References: <168706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168706/commits/c6fae8bb0e343c067643f49feb5994102b615597
X-GitHub-Login: roidelapluie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Julien Pivotto <roidelapluie@o11y.eu>
---
 .../servers/monitoring/prometheus/default.nix |   179 +-
 .../webui/codemirror-promql/default.nix       |    17 -
 .../webui/codemirror-promql/node-packages.nix |  9436 ---
 .../webui/codemirror-promql/package-lock.json | 22167 -------
 .../webui/codemirror-promql/package.json      |    93 -
 .../prometheus/webui/update-web-deps.sh       |    32 -
 .../prometheus/webui/webui/default.nix        |    17 -
 .../prometheus/webui/webui/node-packages.nix  | 17600 ------
 .../prometheus/webui/webui/package-lock.json  | 48650 ----------------
 .../prometheus/webui/webui/package.json       |   109 -
 pkgs/top-level/all-packages.nix               |     2 +-
 11 files changed, 61 insertions(+), 98241 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/node-packages.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package-lock.json
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package.json
 delete mode 100755 pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/default.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/node-packages.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/package-lock.json
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/package.json

[nixlore: this patch is 3840307 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/node-packages.nix b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/node-packages.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package-lock.json b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package-lock.json
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package.json b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package.json
diff --git a/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh b/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/default.nix b/pkgs/servers/monitoring/prometheus/webui/webui/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/node-packages.nix b/pkgs/servers/monitoring/prometheus/webui/webui/node-packages.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/package-lock.json b/pkgs/servers/monitoring/prometheus/webui/webui/package-lock.json
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/package.json b/pkgs/servers/monitoring/prometheus/webui/webui/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c6fae8bb0e343c067643f49feb5994102b615597.patch
