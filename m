From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] stdenv: add allowed requisites for linux
Date: Tue, 27 Jul 2021 12:27:08 +0000
Message-ID: <131676.patch.7c1c26323411@nixpkgs.nixlore.dev>
In-Reply-To: <131676@nixpkgs.nixlore.dev>
References: <131676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131676/commits/7c1c26323411e9951a4e6b0d9b4fe2c9118721bd
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index e9fd91ce2d3d..11eef74a24c6 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -421,6 +421,9 @@ in
           bzip2
           xz
           bash
+          burning-oil
+          oil-uninteractive
+          ncurses6
           binutils.bintools
           coreutils
           diffutils
