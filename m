From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: 0.21.1 -> 0.23.1
Date: Wed, 20 Oct 2021 04:49:11 +0000
Message-ID: <142297.patch.3da1deaa5330@nixpkgs.nixlore.dev>
In-Reply-To: <142297@nixpkgs.nixlore.dev>
References: <142297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142297/commits/3da1deaa533072f26667f323ffc23a2e08070939
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/Cargo.nix     | 11200 ----------------
 .../search/meilisearch/crate-hashes.json      |    13 -
 pkgs/servers/search/meilisearch/default.nix   |    55 +-
 .../meilisearch/remove-default-feature.patch  |    13 +
 .../unify-pest-dependency-version.patch       |    74 -
 pkgs/top-level/all-packages.nix               |     3 +-
 6 files changed, 31 insertions(+), 11327 deletions(-)
 delete mode 100644 pkgs/servers/search/meilisearch/Cargo.nix
 delete mode 100644 pkgs/servers/search/meilisearch/crate-hashes.json
 create mode 100644 pkgs/servers/search/meilisearch/remove-default-feature.patch
 delete mode 100644 pkgs/servers/search/meilisearch/unify-pest-dependency-version.patch

[nixlore: this patch is 365981 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/search/meilisearch/Cargo.nix b/pkgs/servers/search/meilisearch/Cargo.nix
diff --git a/pkgs/servers/search/meilisearch/crate-hashes.json b/pkgs/servers/search/meilisearch/crate-hashes.json
diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
diff --git a/pkgs/servers/search/meilisearch/remove-default-feature.patch b/pkgs/servers/search/meilisearch/remove-default-feature.patch
diff --git a/pkgs/servers/search/meilisearch/unify-pest-dependency-version.patch b/pkgs/servers/search/meilisearch/unify-pest-dependency-version.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3da1deaa533072f26667f323ffc23a2e08070939.patch
