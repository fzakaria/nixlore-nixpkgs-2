From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rover: 0.4.8 -> 0.5.1
Date: Sat, 23 Apr 2022 17:51:15 +0000
Message-ID: <169981.patch.1bb806a08120@nixpkgs.nixlore.dev>
In-Reply-To: <169981@nixpkgs.nixlore.dev>
References: <169981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169981/commits/1bb806a081208bd0893943385576561a49e3c6da
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the librusty_v8 dependency was removed in
https://github.com/apollographql/rover/commit/3e4781d3c476b743aa42a0cdcb802e1a05abe13b
---
 pkgs/development/tools/rover/default.nix      | 12 ++---
 pkgs/development/tools/rover/librusty_v8.nix  | 17 -------
 pkgs/development/tools/rover/schema/etag.id   |  2 +-
 .../tools/rover/schema/schema.graphql         | 44 +++++++++----------
 pkgs/development/tools/rover/update.sh        | 21 ---------
 5 files changed, 26 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/development/tools/rover/librusty_v8.nix

[nixlore: this patch is 410844 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/rover/default.nix b/pkgs/development/tools/rover/default.nix
diff --git a/pkgs/development/tools/rover/librusty_v8.nix b/pkgs/development/tools/rover/librusty_v8.nix
diff --git a/pkgs/development/tools/rover/schema/etag.id b/pkgs/development/tools/rover/schema/etag.id
diff --git a/pkgs/development/tools/rover/schema/schema.graphql b/pkgs/development/tools/rover/schema/schema.graphql
diff --git a/pkgs/development/tools/rover/update.sh b/pkgs/development/tools/rover/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/1bb806a081208bd0893943385576561a49e3c6da.patch
