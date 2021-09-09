From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] peertube: build without import-from-derivation (but huge files instead)
Date: Thu, 09 Sep 2021 20:08:29 +0000
Message-ID: <137220.patch.a5e8a4e9e0c2@nixpkgs.nixlore.dev>
In-Reply-To: <137220@nixpkgs.nixlore.dev>
References: <137220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137220/commits/a5e8a4e9e0c21a0679a0be5f771fabf700fa0ecf
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/client.nix          |     8 +-
 pkgs/servers/peertube/client/package.json |   146 +
 pkgs/servers/peertube/client/yarn.lock    | 13333 ++++++++++++++++++
 pkgs/servers/peertube/client/yarn.nix     | 14141 ++++++++++++++++++++
 pkgs/servers/peertube/default.nix         |    18 +-
 pkgs/servers/peertube/package.json        |   229 +
 pkgs/servers/peertube/server.nix          |     5 +-
 pkgs/servers/peertube/yarn.lock           |  9597 +++++++++++++
 pkgs/servers/peertube/yarn.nix            | 10597 +++++++++++++++
 9 files changed, 48067 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/servers/peertube/client/package.json
 create mode 100644 pkgs/servers/peertube/client/yarn.lock
 create mode 100644 pkgs/servers/peertube/client/yarn.nix
 create mode 100644 pkgs/servers/peertube/package.json
 create mode 100644 pkgs/servers/peertube/yarn.lock
 create mode 100644 pkgs/servers/peertube/yarn.nix

[nixlore: this patch is 2009257 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/peertube/client.nix b/pkgs/servers/peertube/client.nix
diff --git a/pkgs/servers/peertube/client/package.json b/pkgs/servers/peertube/client/package.json
diff --git a/pkgs/servers/peertube/client/yarn.lock b/pkgs/servers/peertube/client/yarn.lock
diff --git a/pkgs/servers/peertube/client/yarn.nix b/pkgs/servers/peertube/client/yarn.nix
diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
diff --git a/pkgs/servers/peertube/package.json b/pkgs/servers/peertube/package.json
diff --git a/pkgs/servers/peertube/server.nix b/pkgs/servers/peertube/server.nix
diff --git a/pkgs/servers/peertube/yarn.lock b/pkgs/servers/peertube/yarn.lock
diff --git a/pkgs/servers/peertube/yarn.nix b/pkgs/servers/peertube/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a5e8a4e9e0c21a0679a0be5f771fabf700fa0ecf.patch
