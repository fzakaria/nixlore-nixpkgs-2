From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazygit: 0.66.3 -> 0.68.0
Date: Wed, 02 Dec 2026 17:25:45 +0000
Message-ID: <596717.patch.7f8665cfcd11@nixpkgs.nixlore.dev>
In-Reply-To: <596717@nixpkgs.nixlore.dev>
References: <596717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596717/commits/7f8665cfcd11584a319b2917a583a3024a04b0ef
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/jesseduffield/lazygit/releases/tag/v0.67.0
https://github.com/jesseduffield/lazygit/releases/tag/v0.68.0

Diff: https://github.com/jesseduffield/lazygit/compare/v0.66.3...v0.68.0
---
 pkgs/by-name/la/lazygit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index a94383c081e4..6056170b9116 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lazygit";
-  version = "0.66.3";
+  version = "0.68.0";
 
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "lazygit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L1L6ElQIGU1NgUdtDre60zGtZDScWFl8ioj/yuk/SmE=";
+    hash = "sha256-zp2mBasYqWmWA1K5ttacmX2RXrocihNNT71REM7xDkk=";
   };
 
   vendorHash = null;
