From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdctl: 2.4.2 -> 2.4.3
Date: Sun, 13 Dec 2026 00:16:46 +0000
Message-ID: <601608.patch.f5e91030ff84@nixpkgs.nixlore.dev>
In-Reply-To: <601608@nixpkgs.nixlore.dev>
References: <601608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601608/commits/f5e91030ff842ea6c02534cf8417f4f871d04763
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
index 704960bf4089..9456f5a93ca9 100644
--- a/pkgs/by-name/ne/nerdctl/package.nix
+++ b/pkgs/by-name/ne/nerdctl/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nerdctl";
-  version = "2.4.2";
+  version = "2.4.3";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "nerdctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z8i/H1SnAIYp9I2VAWkBLVO995bTNvFErZ4mUK2Lcdw=";
+    hash = "sha256-6u1sBPBSrPTxuFxga2rrtXXF01RgRxL+wBBDhkxuKmA=";
   };
 
-  vendorHash = "sha256-LD5GULfYgyVdTzVglwgiZbV4HQ9imz7nqi8jsGyeYs4=";
+  vendorHash = "sha256-qFZ7r8vnl0DTTlUj8LcD5ulRGSd4nE0vjjqimoX09m4=";
 
   nativeBuildInputs = [
     makeWrapper
