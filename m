From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/73] glibc: 2.33-108 -> 2.34-115
Date: Tue, 10 Aug 2021 21:38:48 +0000
Message-ID: <133431.patch.97acaf6d65e8@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431/commits/97acaf6d65e869abf7dc9e6825aef4c0e7b98432
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://sourceware.org/pipermail/libc-alpha/2021-August/129718.html
---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 155232 -> 0 bytes
 .../libraries/glibc/2.34-master.patch.gz      | Bin 0 -> 122816 bytes
 pkgs/development/libraries/glibc/common.nix   |  16 +++----
 .../libraries/glibc/nix-locale-archive.patch  |  45 ++++++++++--------
 4 files changed, 32 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.33-master.patch.gz
 create mode 100644 pkgs/development/libraries/glibc/2.34-master.patch.gz

[nixlore: this patch is 383597 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
diff --git a/pkgs/development/libraries/glibc/2.34-master.patch.gz b/pkgs/development/libraries/glibc/2.34-master.patch.gz
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
diff --git a/pkgs/development/libraries/glibc/nix-locale-archive.patch b/pkgs/development/libraries/glibc/nix-locale-archive.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/97acaf6d65e869abf7dc9e6825aef4c0e7b98432.patch
