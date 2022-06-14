From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offensive-azure: 0.4.10 -> 0.048
Date: Tue, 14 Jun 2022 06:36:03 +0000
Message-ID: <177607.patch.248d914cc4ca@nixpkgs.nixlore.dev>
In-Reply-To: <177607@nixpkgs.nixlore.dev>
References: <177607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177607/commits/248d914cc4ca4dfa6f8781f83dd08331f771fe0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/offensive-azure/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/offensive-azure/default.nix b/pkgs/tools/security/offensive-azure/default.nix
index 9d320d081c22..7c261cf4910f 100644
--- a/pkgs/tools/security/offensive-azure/default.nix
+++ b/pkgs/tools/security/offensive-azure/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "offensive-azure";
-  version = "0.4.10";
+  version = "0.048";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-5JHix+/uGGhXM89VLimI81g4evci5ZUtNV1c1xopjuI=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Dc0Qu0EoVMW3GsP+5E5vGBoL7kiEG+DkY1nPeUIPnBg=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
