From: "Rohan" <rohan@coinzoom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbeaver: 22.2.2 -> 23.0.4
Date: Wed, 17 May 2023 04:49:30 +0000
Message-ID: <232348.patch.e23c4dfd808c@nixpkgs.nixlore.dev>
In-Reply-To: <232348@nixpkgs.nixlore.dev>
References: <232348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232348/commits/e23c4dfd808cc3d47bc1449a3f38d5f08f18520d
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbeaver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index b984047bb7ad..1d50ecb60b40 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -28,16 +28,16 @@ in
   maven = mavenJdk17;
 }) rec {
   pname = "dbeaver";
-  version = "22.2.2"; # When updating also update mvnHash
+  version = "23.0.4"; # When updating also update mvnHash
 
   src = fetchFromGitHub {
     owner = "dbeaver";
     repo = "dbeaver";
     rev = version;
-    hash = "sha256-TUdtrhQ1JzqZx+QNauNA1P/+WDSSeOGIgGX3SdS0JTI=";
+    hash = "sha256-lWUippPLwWg1vdtCSVAL99VrGtTAPJ6KTlSbqX+oXjo=";
   };
 
-  mvnHash = "sha256-ERZYDsPxp1YXteSmunFIgTGZUYqjZJhqrNytLnIUNBQ=";
+  mvnHash = "sha256-GhXCefrZ58RmWFjY5fk3GooTSbfsb5351qPEsAG6hnE=";
   mvnParameters = "-P desktop,all-platforms";
 
   nativeBuildInputs = [
