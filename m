From: "Michael Francis" <michael@melenion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upgrade rover, add mac support
Date: Mon, 17 Oct 2022 14:17:15 +0000
Message-ID: <196427.patch.6628c5bd1ba0@nixpkgs.nixlore.dev>
In-Reply-To: <196427@nixpkgs.nixlore.dev>
References: <196427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196427/commits/6628c5bd1ba0218299914c3f255327e09f428f79
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rover/default.nix      |   23 +-
 pkgs/development/tools/rover/logic.patch      |   24 +
 pkgs/development/tools/rover/schema/etag.id   |    1 -
 pkgs/development/tools/rover/schema/hash.id   |    1 +
 .../tools/rover/schema/schema.graphql         | 1995 +++++++++++++++--
 5 files changed, 1888 insertions(+), 156 deletions(-)
 create mode 100644 pkgs/development/tools/rover/logic.patch
 delete mode 100644 pkgs/development/tools/rover/schema/etag.id
 create mode 100644 pkgs/development/tools/rover/schema/hash.id

[nixlore: this patch is 333400 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/rover/default.nix b/pkgs/development/tools/rover/default.nix
diff --git a/pkgs/development/tools/rover/logic.patch b/pkgs/development/tools/rover/logic.patch
diff --git a/pkgs/development/tools/rover/schema/etag.id b/pkgs/development/tools/rover/schema/etag.id
diff --git a/pkgs/development/tools/rover/schema/hash.id b/pkgs/development/tools/rover/schema/hash.id
diff --git a/pkgs/development/tools/rover/schema/schema.graphql b/pkgs/development/tools/rover/schema/schema.graphql

The whole patch: https://github.com/NixOS/nixpkgs/commit/6628c5bd1ba0218299914c3f255327e09f428f79.patch
