From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.flask-httpauth: 4.0.0 -> 4.1.0
Date: Tue, 09 Jun 2020 08:50:22 +0000
Message-ID: <89898.patch.d5e2e7cb1fa1@nixpkgs.nixlore.dev>
In-Reply-To: <89898@nixpkgs.nixlore.dev>
References: <89898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89898/commits/d5e2e7cb1fa1fbbdad6601ad7acefc7ed7379f44
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-httpauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-httpauth/default.nix b/pkgs/development/python-modules/flask-httpauth/default.nix
index d2e6cf3e47bf..49f1acd6f7de 100644
--- a/pkgs/development/python-modules/flask-httpauth/default.nix
+++ b/pkgs/development/python-modules/flask-httpauth/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "Flask-HTTPAuth";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1z3ad8sm24xl2lazdia92br1a2nigqwaf1lfsa77j5pz6gf2xmj7";
+    sha256 = "006hsjmiv8r9ygpzch308x00a7vnwh5w9v5r3q1lk6h3fm1qw0ly";
   };
 
   propagatedBuildInputs = [ flask ];
