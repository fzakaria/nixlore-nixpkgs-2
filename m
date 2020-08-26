From: "Marvin Strangfeld" <marvin@strangfeld.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: 6.6 -> 6.6.1
Date: Wed, 26 Aug 2020 18:50:19 +0000
Message-ID: <96394.patch.8854285d21a9@nixpkgs.nixlore.dev>
In-Reply-To: <96394@nixpkgs.nixlore.dev>
References: <96394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96394/commits/8854285d21a99097f800a290ba285794bfc6cfa3
X-GitHub-Login: mstrangfeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 73e9bc7b5601..3d3b9dd6b518 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -54,12 +54,12 @@ rec {
   gradle_latest = gradle_6_6;
 
   gradle_6_6 = gradleGen rec {
-    name = "gradle-6.6";
+    name = "gradle-6.6.1";
     nativeVersion = "0.22-milestone-4";
 
     src = fetchurl {
       url = "https://services.gradle.org/distributions/${name}-bin.zip";
-      sha256 = "09a0fnz6fn8yaxm3q3iwyjm3nnaz7k8i1xlpc7sm414py043by76";
+      sha256 = "1b0h1441078nhlkb27kv7l77zb3pr1nwp3db94ss0z7lhx9fswvq";
     };
   };
 
