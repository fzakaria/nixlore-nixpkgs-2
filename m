From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appium-inspector: 2026.11.6 -> 2026.12.1
Date: Mon, 14 Dec 2026 03:22:06 +0000
Message-ID: <602169.patch.1e22629bd208@nixpkgs.nixlore.dev>
In-Reply-To: <602169@nixpkgs.nixlore.dev>
References: <602169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602169/commits/1e22629bd208f8966cf11683892e1fc2c92fe663
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appium-inspector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
index c3d95439d409..4c3da5e9dcd9 100644
--- a/pkgs/by-name/ap/appium-inspector/package.nix
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -19,16 +19,16 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "appium-inspector";
-  version = "2026.11.6";
+  version = "2026.12.1";
 
   src = fetchFromGitHub {
     owner = "appium";
     repo = "appium-inspector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0zt/TPYy8hy7l4/v9L11QgqBuxsiwj5l8eDO8sZHHKU=";
+    hash = "sha256-dzLZ+KZWsU+V6vfEa1cXRcXRhVVhBInHzBbzFhf22QY=";
   };
 
-  npmDepsHash = "sha256-5qOPdGnQXmdZkpHmacKisfI0irsx9gA0NyvR+WZXazU=";
+  npmDepsHash = "sha256-4zFTOMjNJRNYFiKyiGeQNI/8DvhdqpYOxXXsUCffhkE=";
   npmFlags = [ "--ignore-scripts" ];
 
   nativeBuildInputs = [
