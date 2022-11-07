From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: 7.5 -> 7.5.1, 6.9.2 -> 6.9.3
Date: Mon, 07 Nov 2022 15:13:11 +0000
Message-ID: <200035.patch.68c622c3d80f@nixpkgs.nixlore.dev>
In-Reply-To: <200035@nixpkgs.nixlore.dev>
References: <200035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200035/commits/68c622c3d80ffd53bf136c769693160f147c2499
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 0ad6d5a2acfe..8044797c82db 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -127,16 +127,16 @@ rec {
   # https://docs.gradle.org/current/userguide/compatibility.html
 
   gradle_7 = gen {
-    version = "7.5";
+    version = "7.5.1";
     nativeVersion = "0.22-milestone-23";
-    sha256 = "1hjifd98dif0qy6vkqp56v9z7id5cf2bfkdd71ld8nsqqlig51yb";
+    sha256 = "1i4fikapjrxha4bpfkdjycj68154da0jkwlj3rch3rfc21mmkf7n";
     defaultJava = jdk17;
   };
 
   gradle_6 = gen {
-    version = "6.9.2";
+    version = "6.9.3";
     nativeVersion = "0.22-milestone-20";
-    sha256 = "13qyk3f6namw27ynh6nxljxpk9r3l12vxl3f0qpglprdf3c6ydcb";
+    sha256 = "0p83zgszmrwa26a4q8nvzva2af5lfzy6xvcs57y9588smsw51wyw";
     defaultJava = jdk11;
   };
 
