From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: 0.1 -> 0.1.0
Date: Fri, 07 Apr 2023 07:36:41 +0000
Message-ID: <225120.patch.e70f2d487bf5@nixpkgs.nixlore.dev>
In-Reply-To: <225120@nixpkgs.nixlore.dev>
References: <225120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225120/commits/e70f2d487bf5337a696545830c0bd4fbed7d0308
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/typst/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/typst/default.nix b/pkgs/tools/typesetting/typst/default.nix
index 73cb0a819893..7d6f3215fac5 100644
--- a/pkgs/tools/typesetting/typst/default.nix
+++ b/pkgs/tools/typesetting/typst/default.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "typst";
-  version = "0.1";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "typst";
