From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carnix,cratesIO: remove
Date: Tue, 22 Nov 2022 19:15:07 +0000
Message-ID: <202394.patch.82fe76d1cd0f@nixpkgs.nixlore.dev>
In-Reply-To: <202394@nixpkgs.nixlore.dev>
References: <202394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202394/commits/82fe76d1cd0ff6607c4c6383fb9620f6615a84a0
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md      |  221 -
 .../from_md/release-notes/rl-2305.section.xml |    8 +-
 .../manual/release-notes/rl-2305.section.md   |    2 +-
 pkgs/build-support/rust/carnix.nix            |  259 -
 pkgs/build-support/rust/crates-io.nix         | 7756 -----------------
 pkgs/development/compilers/rust/default.nix   |    5 +-
 .../tools/parsing/tree-sitter/default.nix     |    1 -
 pkgs/top-level/aliases.nix                    |    2 +
 pkgs/top-level/all-packages.nix               |    3 -
 9 files changed, 12 insertions(+), 8245 deletions(-)
 delete mode 100644 pkgs/build-support/rust/carnix.nix
 delete mode 100644 pkgs/build-support/rust/crates-io.nix

[nixlore: this patch is 372486 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
diff --git a/pkgs/build-support/rust/crates-io.nix b/pkgs/build-support/rust/crates-io.nix
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/82fe76d1cd0ff6607c4c6383fb9620f6615a84a0.patch
