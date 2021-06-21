From: "Miles Breslin" <milesbreslin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] evscript: Update rev to be upstream
Date: Mon, 21 Jun 2021 02:53:34 +0000
Message-ID: <127621.patch.91179ac7872d@nixpkgs.nixlore.dev>
In-Reply-To: <127621@nixpkgs.nixlore.dev>
References: <127621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127621/commits/91179ac7872d7a4b768e87f8b39fcbf1f79ba561
X-GitHub-Login: MilesBreslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/evscript/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/evscript/default.nix b/pkgs/tools/inputmethods/evscript/default.nix
index 825b3cd328da..13405378ed7d 100644
--- a/pkgs/tools/inputmethods/evscript/default.nix
+++ b/pkgs/tools/inputmethods/evscript/default.nix
@@ -7,7 +7,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "unrelentingtech";
     repo = pname;
-    rev = "410603abf4810320bf79bde90cc85367b71a8b12";
+    rev = "25912c0b6446f31b0f64485af3fa4aa8a93b33df";
     sha256 = "sha256-apq3kHipEX6zOTNwqpIQR46JqmeE7EKVSOGrNNSkyu8=";
   };
 
