From: "Hubert Jasudowicz" <hubert.jasudowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicorn: 2.0.0-rc7 -> 2.0.0
Date: Mon, 26 Sep 2022 17:35:47 +0000
Message-ID: <193066.patch.684f642ef071@nixpkgs.nixlore.dev>
In-Reply-To: <193066@nixpkgs.nixlore.dev>
References: <193066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193066/commits/684f642ef0713dccb8bd4fb22f3c43ff1eef0403
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unicorn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/unicorn/default.nix b/pkgs/development/libraries/unicorn/default.nix
index e558bbbbb542..6d8d5c777a34 100644
--- a/pkgs/development/libraries/unicorn/default.nix
+++ b/pkgs/development/libraries/unicorn/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "unicorn";
-  version = "2.0.0-rc7";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "unicorn-engine";
     repo = pname;
     rev = version;
-    hash = "sha256-qlxtFCJBmouPuUEu8RduZM+rbOr52sGjdb8ZRHWmJ/w=";
+    hash = "sha256-b2YGrPAaaM4zah5Pp3gb8jF5u5IpxPfwuCJy1a5gmZU=";
   };
 
   nativeBuildInputs = [
