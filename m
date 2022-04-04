From: "Tomas Morstein" <nix@fooboo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] yottadb: use libxcrypt
Date: Mon, 04 Apr 2022 18:51:58 +0000
Message-ID: <167220.patch.1881fb89ba36@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/1881fb89ba36236fdab9390db25279c5a3026408
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/yottadb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
index 90049e0c5294..6aa88a86b059 100644
--- a/pkgs/development/yottadb/default.nix
+++ b/pkgs/development/yottadb/default.nix
@@ -13,6 +13,7 @@
   fetchFromGitLab,
   git,
   glibcLocales,
+  libxcrypt,
   icu,
   ncurses,
   openssl,
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
     coreutils-full
     elfutils.dev
     glibcLocales
+    libxcrypt
     icu
     openssl
     util-linux
