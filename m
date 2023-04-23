From: "Varun Madiath" <git@madiathv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] muon: 0.1.0 -> 0.2.0
Date: Sun, 23 Apr 2023 23:16:23 +0000
Message-ID: <227893.patch.b3ca0be6b447@nixpkgs.nixlore.dev>
In-Reply-To: <227893@nixpkgs.nixlore.dev>
References: <227893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227893/commits/b3ca0be6b447322aaa3352139130de8690acf86f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/muon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/muon/default.nix b/pkgs/development/tools/build-managers/muon/default.nix
index 69320cc217e7..eae4320896a7 100644
--- a/pkgs/development/tools/build-managers/muon/default.nix
+++ b/pkgs/development/tools/build-managers/muon/default.nix
@@ -17,14 +17,14 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "muon"
           + lib.optionalString embedSamurai "-embedded-samurai";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromSourcehut {
     name = "muon-src";
     owner = "~lattis";
     repo = "muon";
     rev = finalAttrs.version;
-    hash = "sha256-m382/Y+qOYk7hHdDdOpiYWNWrqpnWPCG4AKGGkmLt4o=";
+    hash = "sha256-ZHWyUV/BqM3ihauXDqDVkZURDDbBiRcEzptyGQmw94I=";
   };
 
   outputs = [ "out" ] ++ lib.optionals buildDocs [ "man" ];
