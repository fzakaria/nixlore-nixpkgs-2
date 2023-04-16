From: "ran xiao" <ben.xiao@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.interface-meta: fix typo
Date: Sun, 16 Apr 2023 01:10:39 +0000
Message-ID: <226378.patch.b9dc645e53e1@nixpkgs.nixlore.dev>
In-Reply-To: <226378@nixpkgs.nixlore.dev>
References: <226378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226378/commits/b9dc645e53e12713fa4818baf978ed251f750e5f
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/interface-meta/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/interface-meta/default.nix b/pkgs/development/python-modules/interface-meta/default.nix
index 952452b07d3c..04daece781e5 100644
--- a/pkgs/development/python-modules/interface-meta/default.nix
+++ b/pkgs/development/python-modules/interface-meta/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     poetry-core
   ];
 
-  propogatedBuildInputs = [
+  propagatedBuildInputs = [
     poetry-dynamic-versioning
   ];
 
