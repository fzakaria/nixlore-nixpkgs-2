From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] lib.systems: add darwinPlatform where necessary
Date: Fri, 05 Feb 2021 07:28:50 +0000
Message-ID: <111988.patch.d0418480f119@nixpkgs.nixlore.dev>
In-Reply-To: <111988@nixpkgs.nixlore.dev>
References: <111988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111988/commits/d0418480f1191167b0416dc3482c90ccd604d9bf
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8a43b86db701..082be8902bb5 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -219,6 +219,7 @@ rec {
     sdkVer = "14.3";
     xcodeVer = "12.3";
     xcodePlatform = "iPhoneSimulator";
+    darwinPlatform = "ios-simulator";
     useiOSPrebuilt = true;
   };
 
@@ -228,6 +229,7 @@ rec {
     sdkVer = "14.3";
     xcodeVer = "12.3";
     xcodePlatform = "iPhoneSimulator";
+    darwinPlatform = "ios-simulator";
     useiOSPrebuilt = true;
   };
 
