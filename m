From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sftpgo-plugin-auth: 1.0.18 -> 1.0.19
Date: Sun, 13 Dec 2026 20:20:13 +0000
Message-ID: <601998.patch.15b0346bbe16@nixpkgs.nixlore.dev>
In-Reply-To: <601998@nixpkgs.nixlore.dev>
References: <601998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601998/commits/15b0346bbe16a6de6dd8c28172d45377e3511013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sftpgo-plugin-auth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix b/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
index c9c1362e32d5..18816c1eff3d 100644
--- a/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
+++ b/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "sftpgo-plugin-auth";
-  version = "1.0.18";
+  version = "1.0.19";
 
   src = fetchFromGitHub {
     owner = "sftpgo";
     repo = "sftpgo-plugin-auth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i3scb/jSdM9PG1nX/DlZy22weOPgx3CPza7nfC+rCIM=";
+    hash = "sha256-hOtUBXVo58uOC7vSBU/xP+H63mz4wWAi3+TBnB2JPjA=";
   };
 
-  vendorHash = "sha256-bkw1yq70ocoymuPOy7BNZYPCT3SNxI/oPWhmU8qlFos=";
+  vendorHash = "sha256-HctQYOgP9h71f9Dcz8nXr+D5Idx9UjeSs3LEBw5zEnA=";
 
   env.CGO_ENABLED = "0";
 
