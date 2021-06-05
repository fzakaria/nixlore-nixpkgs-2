From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] step-ca: use latest buildGoModule
Date: Sat, 05 Jun 2021 14:43:09 +0000
Message-ID: <125801.patch.42a8ab0dbe60@nixpkgs.nixlore.dev>
In-Reply-To: <125801@nixpkgs.nixlore.dev>
References: <125801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125801/commits/42a8ab0dbe600e0ae22d99761a981451446c598c
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acf134771c79171ce183aa85aec162e03763bc30)
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e2c81f509ed..464045e7a7fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3119,7 +3119,6 @@ in
 
   step-ca = callPackage ../tools/security/step-ca {
     inherit (darwin.apple_sdk.frameworks) PCSC;
-    buildGoModule = buildGo115Module;
   };
 
   step-cli = callPackage ../tools/security/step-cli { };
