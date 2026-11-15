From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 1.59.0 -> 1.66.2
Date: Sun, 15 Nov 2026 19:59:38 +0000
Message-ID: <588720.patch.76fc9242ec7a@nixpkgs.nixlore.dev>
In-Reply-To: <588720@nixpkgs.nixlore.dev>
References: <588720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588720/commits/76fc9242ec7a9364d4b0fb871ff9baa9e19c2bfa
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/carthage-software/mago/compare/1.59.0...1.66.2

Changelog: https://github.com/carthage-software/mago/releases/tag/1.66.2
---
 pkgs/by-name/ma/mago/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 5efb04a4e285..30bd43f7c576 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
-  version = "1.59.0";
+  version = "1.66.2";
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = finalAttrs.version;
-    hash = "sha256-AuXjk3JYfKSAH0Uk+xXbfXdkavbWxngAMA6xNqXMBxY=";
+    hash = "sha256-PejtgVG3xRRibHf0qBYT1srIwidOgiXmXHKIIrwL7Y0=";
     forceFetchGit = true; # Does not download all files otherwise
   };
 
-  cargoHash = "sha256-+5reFCiasGbfzXjgisVs20asK8VWNTVNJGBgp02FT/w=";
+  cargoHash = "sha256-VkYUU+iHas7b1qPVWswh/TAOrxOyXxvkMuSh6jd9bKo=";
 
   env = {
     # Get openssl-sys to use pkg-config
