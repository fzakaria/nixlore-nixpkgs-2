From: "Charlotte Van Petegem" <charlotte@vanpetegem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] matrix-sdk-crypto-nodejs: reintroduce 0.1.0-beta.3
Date: Thu, 25 May 2023 20:05:30 +0000
Message-ID: <234057.patch.cc6e2950a71e@nixpkgs.nixlore.dev>
In-Reply-To: <234057@nixpkgs.nixlore.dev>
References: <234057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234057/commits/cc6e2950a71e4cb0b037a4a27d2eb3b6d29013b7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use in matrix-appservice-slack, matrix-appservice-discord & mjolnir

(cherry picked from commit 83292811117d8079648988df23419fd01fbec729)
---
 .../Cargo-beta.3.lock                         | 5564 +++++++++++++++
 .../Cargo-beta.6.lock                         | 6253 +++++++++++++++++
 .../matrix-sdk-crypto-nodejs/Cargo.lock       | 6253 -----------------
 .../matrix-sdk-crypto-nodejs/beta3.nix        |   13 +
 .../matrix-sdk-crypto-nodejs/default.nix      |   66 +-
 .../matrix-sdk-crypto-nodejs/generic.nix      |   60 +
 .../remove-duplicate-dependency.patch         |   55 +
 pkgs/top-level/all-packages.nix               |   13 +-
 8 files changed, 11963 insertions(+), 6314 deletions(-)
 create mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.3.lock
 create mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.6.lock
 delete mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo.lock
 create mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/beta3.nix
 create mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/generic.nix
 create mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/remove-duplicate-dependency.patch

[nixlore: this patch is 454166 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.3.lock b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.3.lock
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.6.lock b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.6.lock
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo.lock b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo.lock
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/beta3.nix b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/beta3.nix
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/default.nix b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/default.nix
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/generic.nix b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/generic.nix
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/remove-duplicate-dependency.patch b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/remove-duplicate-dependency.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cc6e2950a71e4cb0b037a4a27d2eb3b6d29013b7.patch
