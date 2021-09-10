From: "Armijn Hemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/development/python-modules/telfhash/default.nix
Date: Fri, 10 Sep 2021 18:37:01 +0000
Message-ID: <137305.patch.d870c9ac8650@nixpkgs.nixlore.dev>
In-Reply-To: <137305@nixpkgs.nixlore.dev>
References: <137305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137305/commits/d870c9ac865065af3820a362b66bd78df6247167
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/telfhash/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
index ffedfc455719..12f86c20211a 100644
--- a/pkgs/development/python-modules/telfhash/default.nix
+++ b/pkgs/development/python-modules/telfhash/default.nix
@@ -20,8 +20,9 @@ buildPythonPackage {
 
   # The tlsh library's name is just "tlsh"
   postPatch = ''
-    substituteInPlace requirements.txt --replace "python-tlsh" "tlsh"
-    substituteInPlace requirements.txt --replace "py-tlsh" "tlsh"
+    substituteInPlace requirements.txt \
+    	--replace "python-tlsh" "tlsh" \
+       --replace "py-tlsh" "tlsh"
   '';
 
   propagatedBuildInputs = [
