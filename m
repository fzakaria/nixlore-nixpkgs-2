From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/deezer-python/default.nix
Date: Mon, 19 Apr 2021 19:58:22 +0000
Message-ID: <119892.patch.b8909fbcb2b9@nixpkgs.nixlore.dev>
In-Reply-To: <119892@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892/commits/b8909fbcb2b91b6ed095f90855f063f82d178131
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deezer-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
index e1925ffa5880..7d7c54658a3f 100644
--- a/pkgs/development/python-modules/deezer-python/default.nix
+++ b/pkgs/development/python-modules/deezer-python/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "A friendly Python wrapper around the Deezer API";
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/browniebroke/deezer-python";
     license = licenses.mit;
     maintainers = with maintainers; [ synthetica ];
   };
