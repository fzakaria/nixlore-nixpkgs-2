From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pyscf: change homepage to github repo
Date: Wed, 23 Jun 2021 10:27:07 +0000
Message-ID: <127880.patch.db7cd1b98f43@nixpkgs.nixlore.dev>
In-Reply-To: <127880@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880/commits/db7cd1b98f43ae4aee1f49f6adb808c212049b58
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 9100bb8d96ee..ff1da429bd54 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python-based simulations of chemistry framework";
-    homepage = "https://pyscf.github.io/";
+    homepage = "https://github.com/pyscf/pyscf";
     license = licenses.asl20;
     platforms = platforms.linux;
     maintainers = [ maintainers.sheepforce ];
