From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! add license and maintainer
Date: Wed, 19 Aug 2020 09:10:56 +0000
Message-ID: <95790.patch.c3d93dd572a2@nixpkgs.nixlore.dev>
In-Reply-To: <95790@nixpkgs.nixlore.dev>
References: <95790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95790/commits/c3d93dd572a252a99a4dcbb93dc798a19440b330
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/avro/default.nix b/pkgs/development/python-modules/avro/default.nix
index 02b2d433e2bc..fbda87404f69 100644
--- a/pkgs/development/python-modules/avro/default.nix
+++ b/pkgs/development/python-modules/avro/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   meta = with stdenv.lib; {
     description = "A serialization and RPC framework";
     homepage = "https://pypi.python.org/pypi/avro/";
-    license = licenses.apache2;
+    license = licenses.asl20;
     maintainers = [ maintainers.zimbatm ];
   };
 }
