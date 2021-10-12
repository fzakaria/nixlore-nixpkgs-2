From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] slugid: remove dev deps
Date: Tue, 12 Oct 2021 20:34:20 +0000
Message-ID: <141409.patch.291173f3b843@nixpkgs.nixlore.dev>
In-Reply-To: <141409@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409/commits/291173f3b843c39771a32e968a9a0b0b8e7b4088
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slugid/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
index 6025dc20fe44..a9eb83fea529 100644
--- a/pkgs/development/python-modules/slugid/default.nix
+++ b/pkgs/development/python-modules/slugid/default.nix
@@ -14,11 +14,10 @@ buildPythonPackage rec {
     sha256 = "McBxGRi8KqVhe2Xez5k4G67R5wBCCoh41dRsTKW4xMA=";
   };
 
-  propagatedBuildInputs = [ tox twine ];
   pythonImportsCheck = [
     "slugid"
   ];
-  
+
   doCheck = false; # has no tests
   meta = with lib; {
     description = "URL-safe base64 UUID encoder for generating 22 character slugs";
@@ -26,4 +25,4 @@ buildPythonPackage rec {
     license = licenses.mpl20;
     maintainers = with maintainers; [ milahu ];
   };
-} 
+}
