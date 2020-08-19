From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add license and maintainer
Date: Wed, 19 Aug 2020 09:10:55 +0000
Message-ID: <95790.patch.649decc319c4@nixpkgs.nixlore.dev>
In-Reply-To: <95790@nixpkgs.nixlore.dev>
References: <95790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95790/commits/649decc319c428a6e48b35df9407391fe799ee57
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avro/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/avro/default.nix b/pkgs/development/python-modules/avro/default.nix
index 7dbe3bed4300..02b2d433e2bc 100644
--- a/pkgs/development/python-modules/avro/default.nix
+++ b/pkgs/development/python-modules/avro/default.nix
@@ -24,5 +24,7 @@ buildPythonPackage rec {
   meta = with stdenv.lib; {
     description = "A serialization and RPC framework";
     homepage = "https://pypi.python.org/pypi/avro/";
+    license = licenses.apache2;
+    maintainers = [ maintainers.zimbatm ];
   };
 }
