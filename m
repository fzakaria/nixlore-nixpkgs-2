From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: 2.30.3 -> 2.33.3
Date: Fri, 21 Jan 2022 17:17:33 +0000
Message-ID: <156078.patch.8c60c4e69bc6@nixpkgs.nixlore.dev>
In-Reply-To: <156078@nixpkgs.nixlore.dev>
References: <156078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156078/commits/8c60c4e69bc6d4c3ec21861adccad64fcc34940f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now with extra crimes
---
 .../servers/monitoring/prometheus/default.nix |   111 +-
 .../webui/codemirror-promql/default.nix       |    17 -
 .../webui/codemirror-promql/node-packages.nix |  9436 ---
 .../webui/codemirror-promql/package-lock.json | 22167 -------
 .../webui/codemirror-promql/package.json      |    93 -
 .../prometheus/webui/update-web-deps.sh       |    32 -
 .../prometheus/webui/webui/default.nix        |    17 -
 .../prometheus/webui/webui/node-packages.nix  | 17600 ------
 .../prometheus/webui/webui/package-lock.json  | 48650 ----------------
 .../prometheus/webui/webui/package.json       |   109 -
 10 files changed, 55 insertions(+), 98177 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/node-packages.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package-lock.json
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package.json
 delete mode 100755 pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/default.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/node-packages.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/package-lock.json
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/package.json

[nixlore: this patch is 3835956 bytes, so its hunks are left out. The file headers below are complete.]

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

The whole patch: https://github.com/NixOS/nixpkgs/commit/8c60c4e69bc6d4c3ec21861adccad64fcc34940f.patch
