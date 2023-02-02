From: "Chaoky" <levimanga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] activitywatch: lint
Date: Thu, 02 Feb 2023 01:41:19 +0000
Message-ID: <214085.patch.cc19650a9f5b@nixpkgs.nixlore.dev>
In-Reply-To: <214085@nixpkgs.nixlore.dev>
References: <214085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214085/commits/cc19650a9f5b1e17f091ee30ca722e3521010f04
X-GitHub-Login: chaoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/activitywatch/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/activitywatch/default.nix b/pkgs/applications/misc/activitywatch/default.nix
index 4197383c540a..b30944bb724e 100644
--- a/pkgs/applications/misc/activitywatch/default.nix
+++ b/pkgs/applications/misc/activitywatch/default.nix
@@ -6,8 +6,7 @@ stdenv.mkDerivation rec {
   version = "0.12.1";
 
   src = fetchzip {
-    url =
-      "https://github.com/ActivityWatch/activitywatch/releases/download/v${version}/activitywatch-v${version}-linux-x86_64.zip";
+    url = "https://github.com/ActivityWatch/activitywatch/releases/download/v${version}/activitywatch-v${version}-linux-x86_64.zip";
     hash = "sha256-VdnAKcLQBWBVZqRyD1xoYuAfvTeCtcFJp3/slkQ6ynk=";
   };
 
@@ -36,8 +35,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description =
-      "ActivityWatch is an app that automatically tracks how you spend time on your devices.";
+    description = "ActivityWatch is an app that automatically tracks how you spend time on your devices.";
     longDescription = ''
       ActivityWatch is an app that automatically tracks how you spend time on your devices.
       It is open source, privacy-first, cross-platform, and a great alternative to services like RescueTime, ManicTime, and WakaTime.
