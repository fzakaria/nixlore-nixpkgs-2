From: "jakobkukla" <jakob.kukla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] androidenv: fix non-existent emulatorVersion
Date: Thu, 22 Dec 2022 15:13:31 +0000
Message-ID: <207274.patch.8851f074f871@nixpkgs.nixlore.dev>
In-Reply-To: <207274@nixpkgs.nixlore.dev>
References: <207274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207274/commits/8851f074f871c9e6fe6b373fabee11b4d1484e10
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/compose-android-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index e6e29aa98479..ae7b8d3a1cc8 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -6,7 +6,7 @@
 , platformToolsVersion ? "33.0.2"
 , buildToolsVersions ? [ "32.0.0" ]
 , includeEmulator ? false
-, emulatorVersion ? "31.3.7"
+, emulatorVersion ? "31.3.9"
 , platformVersions ? []
 , includeSources ? false
 , includeSystemImages ? false
