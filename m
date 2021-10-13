From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: 2.27.1 -> 2.30.3
Date: Wed, 13 Oct 2021 09:50:47 +0000
Message-ID: <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
In-Reply-To: <141477@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477/commits/c319107a930fc1bbec20751faafab6409ef61c6b
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/monitoring/prometheus/default.nix |    71 +-
 .../prometheus/update-webui-deps.sh           |    20 -
 .../monitoring/prometheus/webui-package.json  |   114 -
 .../monitoring/prometheus/webui-yarndeps.nix  | 12773 ----
 .../webui/codemirror-promql/default.nix       |    17 +
 .../webui/codemirror-promql/node-packages.nix |  9436 +++
 .../webui/codemirror-promql/package-lock.json | 22167 +++++++
 .../webui/codemirror-promql/package.json      |    93 +
 .../prometheus/webui/update-web-deps.sh       |    32 +
 .../prometheus/webui/webui/default.nix        |    17 +
 .../prometheus/webui/webui/node-packages.nix  | 17600 ++++++
 .../prometheus/webui/webui/package-lock.json  | 48650 ++++++++++++++++
 .../prometheus/webui/webui/package.json       |   109 +
 13 files changed, 98179 insertions(+), 12920 deletions(-)
 delete mode 100755 pkgs/servers/monitoring/prometheus/update-webui-deps.sh
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui-package.json
 delete mode 100644 pkgs/servers/monitoring/prometheus/webui-yarndeps.nix
 create mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix
 create mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/node-packages.nix
 create mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package-lock.json
 create mode 100644 pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package.json
 create mode 100755 pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh
 create mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/default.nix
 create mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/node-packages.nix
 create mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/package-lock.json
 create mode 100644 pkgs/servers/monitoring/prometheus/webui/webui/package.json

[nixlore: this patch is 4351522 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/update-webui-deps.sh b/pkgs/servers/monitoring/prometheus/update-webui-deps.sh
diff --git a/pkgs/servers/monitoring/prometheus/webui-package.json b/pkgs/servers/monitoring/prometheus/webui-package.json
diff --git a/pkgs/servers/monitoring/prometheus/webui-yarndeps.nix b/pkgs/servers/monitoring/prometheus/webui-yarndeps.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/node-packages.nix b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/node-packages.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package-lock.json b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package-lock.json
diff --git a/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package.json b/pkgs/servers/monitoring/prometheus/webui/codemirror-promql/package.json
diff --git a/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh b/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/default.nix b/pkgs/servers/monitoring/prometheus/webui/webui/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/node-packages.nix b/pkgs/servers/monitoring/prometheus/webui/webui/node-packages.nix
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/package-lock.json b/pkgs/servers/monitoring/prometheus/webui/webui/package-lock.json
diff --git a/pkgs/servers/monitoring/prometheus/webui/webui/package.json b/pkgs/servers/monitoring/prometheus/webui/webui/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/c319107a930fc1bbec20751faafab6409ef61c6b.patch
