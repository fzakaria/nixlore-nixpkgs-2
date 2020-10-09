From: "Greg Hale" <ImAlsoGreg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/onnxconverter-common/default.nix
Date: Fri, 09 Oct 2020 16:14:40 +0000
Message-ID: <100093.patch.579c1ffe9892@nixpkgs.nixlore.dev>
In-Reply-To: <100093@nixpkgs.nixlore.dev>
References: <100093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100093/commits/579c1ffe9892307710a3add333fa121616806710
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 .../development/python-modules/onnxconverter-common/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
index 484de1404324..b0a623dbb62b 100644
--- a/pkgs/development/python-modules/onnxconverter-common/default.nix
+++ b/pkgs/development/python-modules/onnxconverter-common/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/microsoft/onnxconverter-common/";
-    description = "functions and utilities for converting from variousAI frameworks to ONNX";
+    description = "Functions and utilities for converting from variousAI frameworks to ONNX";
     license = licenses.mit;
     maintainers = with maintainers; [ imalsogreg ];
   };
