From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pynisher: update homepage
Date: Thu, 04 May 2023 14:23:03 +0000
Message-ID: <229908.patch.ad29cf7d850c@nixpkgs.nixlore.dev>
In-Reply-To: <229908@nixpkgs.nixlore.dev>
References: <229908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229908/commits/ad29cf7d850ce80b99dcdec76a3d7a9adbe449ee
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynisher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynisher/default.nix b/pkgs/development/python-modules/pynisher/default.nix
index 8dc5d1eaa9f6..64fb8013726f 100644
--- a/pkgs/development/python-modules/pynisher/default.nix
+++ b/pkgs/development/python-modules/pynisher/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Module intended to limit a functions resources";
-    homepage = "https://github.com/sfalkner/pynisher";
+    homepage = "https://github.com/automl/pynisher";
     license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
   };
