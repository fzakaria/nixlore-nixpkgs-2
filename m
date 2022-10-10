From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] fixup! python3Packages.txtai: init at 5.0.0
Date: Mon, 10 Oct 2022 19:43:38 +0000
Message-ID: <195402.patch.872d51f5b265@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/872d51f5b26504b227d4f413ee5f80e9b2ece934
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index 2c65e25cec59..9a9d266700bf 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -102,7 +102,7 @@ buildPythonPackage rec {
     extras // { all = concatLists (attrValues extras); };
 
   meta = with lib; {
-    description = "Build AI-powered semantic search applications ";
+    description = "Build AI-powered semantic search applications";
     homepage = "https://github.com/neuml/txtai";
     license = licenses.asl20;
     maintainers = with maintainers; [ ehllie ];
