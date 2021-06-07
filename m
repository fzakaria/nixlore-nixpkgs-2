From: "Jonathan Ringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update doc/stdenv/stdenv.chapter.md
Date: Mon, 07 Jun 2021 00:54:17 +0000
Message-ID: <126032.patch.d0644c2bee4a@nixpkgs.nixlore.dev>
In-Reply-To: <126032@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032/commits/d0644c2bee4a997de9024fab9bb110408a8dbc2f
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Mulligan <ryan@ryantm.com>
---
 doc/stdenv/stdenv.chapter.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 91ad8520a75f..7fb2c20581f6 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1080,9 +1080,7 @@ Flags passed to cmake. `cmakeFlags = "-DBUILD_SHARED_LIB=ON -DENABLE_LTO=ON";`
 Flag array passed to cmake. `cmakeFlagsArray = [ "-DBUILD_SHARED_LIB=ON" "-DENABLE_LTO=ON" ];`
 
 ::: note
-::: title
-Caution with whitespace
-:::
+# Caution with whitespace
 
 The bash stringification will destroy boundaries between whitespace with both `cmakeFlags` and `cmakeFlagsArray`. Ensure to use single quotes `'` to preserve whitespace.
 :::
