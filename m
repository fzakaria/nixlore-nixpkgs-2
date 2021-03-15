From: =?utf-8?q?Bastian_K=C3=B6cher?= <info@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer: 2021-03-01 -> 2021-03-15
Date: Mon, 15 Mar 2021 18:20:59 +0000
Message-ID: <116452.patch.a88aa04c28d0@nixpkgs.nixlore.dev>
In-Reply-To: <116452@nixpkgs.nixlore.dev>
References: <116452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116452/commits/a88aa04c28d05895ee624db50154f1c2e06564b5
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.nix           | 3194 +++++++----------
 .../tools/rust/rust-analyzer/default.nix      |    6 +-
 .../tools/rust/rust-analyzer/generic.nix      |    2 +
 .../tools/rust/rust-analyzer/rust_1_49.patch  |   13 +
 .../rust-analyzer/build-deps/package.json     |    1 +
 5 files changed, 1403 insertions(+), 1813 deletions(-)
 create mode 100644 pkgs/development/tools/rust/rust-analyzer/rust_1_49.patch

[nixlore: this patch is 308805 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
diff --git a/pkgs/development/tools/rust/rust-analyzer/rust_1_49.patch b/pkgs/development/tools/rust/rust-analyzer/rust_1_49.patch
diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json b/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/a88aa04c28d05895ee624db50154f1c2e06564b5.patch
