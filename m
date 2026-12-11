From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-swift: 1.41.0 -> 1.43.0
Date: Fri, 11 Dec 2026 11:19:08 +0000
Message-ID: <600734.patch.05e986748abb@nixpkgs.nixlore.dev>
In-Reply-To: <600734@nixpkgs.nixlore.dev>
References: <600734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600734/commits/05e986748abb960e5b8aeb22ab1f81213f14229f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211111908.qBAvPKv0pNCCEoAWDlPqFFiio0AfjKfQsfY51gryZ54@z>

---
 pkgs/by-name/pr/protoc-gen-swift/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
index 6ee369f732337..85e295e73662a 100644
--- a/pkgs/by-name/pr/protoc-gen-swift/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-swift/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "protoc-gen-swift";
-  version = "1.41.0";
+  version = "1.43.0";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "swift-protobuf";
     rev = "${finalAttrs.version}";
-    hash = "sha256-DEXskoBnd2M64QP0hKyzMDQRQNRetKE3NpNO8CgyaPA=";
+    hash = "sha256-IsSYcY+JrfdY1wyQ24Qqvsu6N1JgJKkeeVAvmSix0tk=";
     fetchSubmodules = true;
   };
 
