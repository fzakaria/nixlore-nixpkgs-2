From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pumpkin: 0.2.2+26.3-26.60 -> 0.3.0+26.4-26.70
Date: Sun, 13 Dec 2026 14:55:44 +0000
Message-ID: <601885.patch.bf4ae7843fe0@nixpkgs.nixlore.dev>
In-Reply-To: <601885@nixpkgs.nixlore.dev>
References: <601885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601885/commits/bf4ae7843fe08cc1a6b964bdad8c2764bd5100b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pumpkin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
index 44a3bf025ec3..105f18e599d9 100644
--- a/pkgs/by-name/pu/pumpkin/package.nix
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pumpkin";
-  version = "0.2.2+26.3-26.60";
+  version = "0.3.0+26.4-26.70";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
