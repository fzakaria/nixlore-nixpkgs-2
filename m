From: "Aaron Arinder" <aaronarinder@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rover: 0.5.1 -> 0.11.0
Date: Tue, 07 Feb 2023 19:09:53 +0000
Message-ID: <215180.patch.64a2ee45ea50@nixpkgs.nixlore.dev>
In-Reply-To: <215180@nixpkgs.nixlore.dev>
References: <215180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215180/commits/64a2ee45ea50ecf50761e02d5c6badac6ea501d6
X-GitHub-Login: aaronArinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rover/default.nix      |   31 +-
 pkgs/development/tools/rover/schema/etag.id   |    2 +-
 pkgs/development/tools/rover/schema/hash.id   |    1 +
 .../tools/rover/schema/schema.graphql         | 2108 +++++++++++++++--
 4 files changed, 1982 insertions(+), 160 deletions(-)
 create mode 100644 pkgs/development/tools/rover/schema/hash.id

[nixlore: this patch is 338518 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/rover/default.nix b/pkgs/development/tools/rover/default.nix
diff --git a/pkgs/development/tools/rover/schema/etag.id b/pkgs/development/tools/rover/schema/etag.id
diff --git a/pkgs/development/tools/rover/schema/hash.id b/pkgs/development/tools/rover/schema/hash.id
diff --git a/pkgs/development/tools/rover/schema/schema.graphql b/pkgs/development/tools/rover/schema/schema.graphql

The whole patch: https://github.com/NixOS/nixpkgs/commit/64a2ee45ea50ecf50761e02d5c6badac6ea501d6.patch
