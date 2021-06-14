From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/biology/truvari/default.nix
Date: Mon, 14 Jun 2021 14:07:51 +0000
Message-ID: <126839.patch.01c3d13a359a@nixpkgs.nixlore.dev>
In-Reply-To: <126839@nixpkgs.nixlore.dev>
References: <126839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126839/commits/01c3d13a359a9e16dc3e568ba26ec894dcf9ceec
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/truvari/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
index 3442d222a040..31c1fc50ee3e 100644
--- a/pkgs/applications/science/biology/truvari/default.nix
+++ b/pkgs/applications/science/biology/truvari/default.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
     owner = "spiralgenetics";
     repo = "truvari";
     rev = "v${version}";
-    sha256 = "sha256:14nsdbj063qm175xxixs34cihvsiskc9gym8pg7gbwsh13k5a00h";
+    sha256 = "14nsdbj063qm175xxixs34cihvsiskc9gym8pg7gbwsh13k5a00h";
   };
 
   postPatch = ''
