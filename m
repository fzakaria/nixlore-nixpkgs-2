From: "wahtique" <williamvphan@yahoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt: 1.9.0 -> 1.9.1
Date: Tue, 27 Jun 2023 14:39:12 +0000
Message-ID: <240143.patch.3fffef22c308@nixpkgs.nixlore.dev>
In-Reply-To: <240143@nixpkgs.nixlore.dev>
References: <240143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240143/commits/3fffef22c308f2d717589a09134a9fd23615b755
X-GitHub-Login: wahtique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

following release https://github.com/sbt/sbt/releases/tag/v1.9.1
---
 pkgs/development/tools/build-managers/sbt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
index 2678e3735dfd..c8696d75c51b 100644
--- a/pkgs/development/tools/build-managers/sbt/default.nix
+++ b/pkgs/development/tools/build-managers/sbt/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-zFWTSOr5z75s4i9omx5EDI4FtOSc1r6jmHZHd7N5SMQ=";
+    hash = "sha256-KcylFTzJYxXW5CN3flgAuDHkVyO0dzLCB6Zu+lyk/Cs=";
   };
 
   postPatch = ''
