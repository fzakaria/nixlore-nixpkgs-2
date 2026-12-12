From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-cli: 3.97.1 -> 3.98.0
Date: Sat, 12 Dec 2026 23:54:51 +0000
Message-ID: <601606.patch.1805a72627d1@nixpkgs.nixlore.dev>
In-Reply-To: <601606@nixpkgs.nixlore.dev>
References: <601606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601606/commits/1805a72627d1cc106c3cb15f618935c2c212316c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 48b7378ef14b..93832daec150 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -31,14 +31,14 @@ in
 
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "oci-cli";
-  version = "3.97.1";
+  version = "3.98.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uFtx2/nFnXLT0J4xPpnN7JG/cfe3ew+P3Fr7WL0/bMc=";
+    hash = "sha256-5wWgwwu/ncbEcejExHBvieoQYp6s73ffuKdQr4VbRAg=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
