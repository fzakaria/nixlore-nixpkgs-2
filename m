From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Update pkgs/development/python-modules/slugid/default.nix
Date: Tue, 12 Oct 2021 20:34:21 +0000
Message-ID: <141409.patch.4a8cc41e28b7@nixpkgs.nixlore.dev>
In-Reply-To: <141409@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409/commits/4a8cc41e28b7815164b97c1790afab91d726352f
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slugid/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
index a9eb83fea529..34f394bee302 100644
--- a/pkgs/development/python-modules/slugid/default.nix
+++ b/pkgs/development/python-modules/slugid/default.nix
@@ -14,11 +14,12 @@ buildPythonPackage rec {
     sha256 = "McBxGRi8KqVhe2Xez5k4G67R5wBCCoh41dRsTKW4xMA=";
   };
 
+  doCheck = false; # has no tests
+
   pythonImportsCheck = [
     "slugid"
   ];
 
-  doCheck = false; # has no tests
   meta = with lib; {
     description = "URL-safe base64 UUID encoder for generating 22 character slugs";
     homepage = "https://github.com/taskcluster/slugid.py";
