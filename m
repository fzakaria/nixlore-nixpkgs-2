From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-download: remove
Date: Tue, 11 Oct 2022 23:31:31 +0000
Message-ID: <195599.patch.91cd04e7ee53@nixpkgs.nixlore.dev>
In-Reply-To: <195599@nixpkgs.nixlore.dev>
References: <195599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195599/commits/91cd04e7ee535c055874431fee416d08bf559aad
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-download/Cargo.nix       |  675 ---
 .../tools/rust/cargo-download/crates-io.nix   | 5289 -----------------
 .../tools/rust/cargo-download/default.nix     |   14 -
 pkgs/top-level/aliases.nix                    |    1 +
 pkgs/top-level/all-packages.nix               |    1 -
 5 files changed, 1 insertion(+), 5979 deletions(-)
 delete mode 100644 pkgs/development/tools/rust/cargo-download/Cargo.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-download/crates-io.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-download/default.nix

[nixlore: this patch is 262603 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/rust/cargo-download/Cargo.nix b/pkgs/development/tools/rust/cargo-download/Cargo.nix
diff --git a/pkgs/development/tools/rust/cargo-download/crates-io.nix b/pkgs/development/tools/rust/cargo-download/crates-io.nix
diff --git a/pkgs/development/tools/rust/cargo-download/default.nix b/pkgs/development/tools/rust/cargo-download/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/91cd04e7ee535c055874431fee416d08bf559aad.patch
