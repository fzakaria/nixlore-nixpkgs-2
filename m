From: "Georgi Ivanov" <11692649+gflex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniwm_0_9_5
Date: Sun, 13 Dec 2026 20:39:00 +0000
Message-ID: <602015.patch.76ec54ecc579@nixpkgs.nixlore.dev>
In-Reply-To: <602015@nixpkgs.nixlore.dev>
References: <602015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602015/commits/76ec54ecc57968d44b742b2b3db82da892c38e8d
X-GitHub-Login: gflex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
index eb1e14f3916f..d44cb84e36fd 100644
--- a/pkgs/by-name/om/omniwm/package.nix
+++ b/pkgs/by-name/om/omniwm/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "omniwm";
-  version = "0.9.0";
+  version = "0.9.5";
 
   src = fetchurl {
     url = "https://github.com/OmniNull/OmniWM/releases/download/v${finalAttrs.version}/OmniWM-v${finalAttrs.version}.zip";
-    hash = "sha256-yASw8mAXBvRs58Ue3xcy1Kjh4R0INDnNnsOZqyqCkVc=";
+    hash = "sha256-f7HbyJ6BhFk+6u7UY2YZU7uaQ2Gq/Kvq+9B3i5IZJC4=";
   };
 
   sourceRoot = "OmniWM.app";
