From: "Zoroark" <utybodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gradle: fix trailing whitespace
Date: Thu, 22 Dec 2022 18:28:27 +0000
Message-ID: <207308.patch.3a2203325a87@nixpkgs.nixlore.dev>
In-Reply-To: <207308@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308/commits/3a2203325a873ad36c070938fcef73e505915e25
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index ad979a58ccf1..a43052bc7bc8 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -72,7 +72,7 @@ rec {
               let
                 javaHomeProperty = "org.gradle.java.home=" + java;
                 toolchainsProperty = "org.gradle.java.installations.paths=" + (concatStringsSep "," javaToolchains);
-                toolchainsPropertyWithCheck = 
+                toolchainsPropertyWithCheck =
                 if (hasToolchainSupport || (length javaToolchains) == 0) then toolchainsProperty
                 else lib.warn "This Gradle version (${version}) does not have toolchain support, yet the 'javaToolchains' list is not empty. The used toolchain will be ignored by Gradle." toolchainsProperty;
                 propDefs = concatStringsSep "\n" [ javaHomeProperty toolchainsPropertyWithCheck ];
