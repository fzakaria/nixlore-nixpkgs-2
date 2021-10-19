From: "Luke Gorrie" <luke@nuddy.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lisp-modules/shell.nix: Add openblas for MGL.
Date: Tue, 19 Oct 2021 13:05:22 +0000
Message-ID: <142209.patch.9524c786ec6f@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209/commits/9524c786ec6f4d4d266c96e7dcb761759293206a
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/shell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix
index 9fc0c0b2aa0a..dcec6db8edd3 100644
--- a/pkgs/development/lisp-modules/shell.nix
+++ b/pkgs/development/lisp-modules/shell.nix
@@ -25,6 +25,7 @@ self = rec {
       libfixposix
       libmysqlclient
       libuv
+      openblas
       openssl
       openssl_lib_marked
       pango
