From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.sqlalchemy-migrate: 0.12.0 -> 0.13.0
Date: Fri, 01 Jan 2021 17:31:27 +0000
Message-ID: <108145.patch.d3e0f5bc918c@nixpkgs.nixlore.dev>
In-Reply-To: <108145@nixpkgs.nixlore.dev>
References: <108145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108145/commits/d3e0f5bc918cab3ae871f461ac88a340d87dfa9c
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sqlalchemy-migrate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-migrate/default.nix b/pkgs/development/python-modules/sqlalchemy-migrate/default.nix
index c64d8f61f79c..1f5c893c6dbc 100644
--- a/pkgs/development/python-modules/sqlalchemy-migrate/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-migrate/default.nix
@@ -5,11 +5,11 @@
 }:
 buildPythonPackage rec {
   pname = "sqlalchemy-migrate";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1bngmbcry97kwhrxwm0d74zg9qg7gmiws6rd78xshyfgpcqdmylc";
+    sha256 = "1y0lcqii7b4vp7yh9dyxrl4i77hi8jkkw7d06mgdw2h458ljxh0b";
   };
 
   # See: https://review.openstack.org/#/c/608382/
