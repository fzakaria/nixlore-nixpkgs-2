From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imaginer: init at 0.1.3
Date: Fri, 05 May 2023 09:50:42 +0000
Message-ID: <230079.patch.aa2b299af691@nixpkgs.nixlore.dev>
In-Reply-To: <230079@nixpkgs.nixlore.dev>
References: <230079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230079/commits/aa2b299af691d69713bb7cdc714360b4d32849a8
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/imaginer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/imaginer/default.nix b/pkgs/applications/misc/imaginer/default.nix
index 6d4a9de9c11e..3f2b99954e08 100644
--- a/pkgs/applications/misc/imaginer/default.nix
+++ b/pkgs/applications/misc/imaginer/default.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "ImaginerApp";
     repo = "Imaginer";
-    rev = "v0.1.3";
+    rev = "v${version}";
     hash = "sha256-x1ZnmfaMfxnITiuFDlMPfTU8KZbd1ME9jDevnlsrbJs=";
   };
 
