From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpodder: 3.10.21 -> 3.11.0
Date: Sat, 13 Aug 2022 23:10:04 +0000
Message-ID: <186538.patch.b6ae98bbb11f@nixpkgs.nixlore.dev>
In-Reply-To: <186538@nixpkgs.nixlore.dev>
References: <186538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186538/commits/b6ae98bbb11f21e3bf950b03830eb13b0b719464
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gpodder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index 6db530a2c233..40819a7e9b6d 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -5,14 +5,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gpodder";
-  version = "3.10.21";
+  version = "3.11.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = version;
-    sha256 = "0n73jm5ypsj962gpr0dk10lqh83giqsczm63wchyhmrkyf1wgga1";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-d2i9yevs8BUAX4lKVdHfJozBrCy46gRYMsiq+yawB40=";
   };
 
   patches = [
