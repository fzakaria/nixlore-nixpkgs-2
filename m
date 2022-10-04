From: "Pavel Zolotarevskiy" <contact@flexagoon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dart: remove myself from maintainers
Date: Tue, 04 Oct 2022 20:37:28 +0000
Message-ID: <194482.patch.6b4bcde22d1d@nixpkgs.nixlore.dev>
In-Reply-To: <194482@nixpkgs.nixlore.dev>
References: <194482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194482/commits/6b4bcde22d1d2c5ce421111de1bef430c4d33f6b
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/dart/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
index a18ec6d7e8ae..3f118243f22d 100644
--- a/pkgs/development/interpreters/dart/default.nix
+++ b/pkgs/development/interpreters/dart/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     homepage = "https://www.dartlang.org/";
-    maintainers = with maintainers; [ grburst flexagoon ];
+    maintainers = with maintainers; [ grburst ];
     description = "Scalable programming language, with robust libraries and runtimes, for building web, server, and mobile apps";
     longDescription = ''
       Dart is a class-based, single inheritance, object-oriented language
