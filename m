From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] telfhash: fix indent style
Date: Fri, 10 Sep 2021 18:37:03 +0000
Message-ID: <137305.patch.dcf641cb8131@nixpkgs.nixlore.dev>
In-Reply-To: <137305@nixpkgs.nixlore.dev>
References: <137305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137305/commits/dcf641cb81319b43c98b5f471f1dfea367825064
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/telfhash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
index b74f5fb29447..29492621d581 100644
--- a/pkgs/development/python-modules/telfhash/default.nix
+++ b/pkgs/development/python-modules/telfhash/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   # The tlsh library's name is just "tlsh"
   postPatch = ''
     substituteInPlace requirements.txt \
-    	--replace "python-tlsh" "tlsh" \
+       --replace "python-tlsh" "tlsh" \
        --replace "py-tlsh" "tlsh"
   '';
 
