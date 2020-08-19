From: =?utf-8?q?Stian_L=C3=A5gstad?= <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: wtf-peewee: 3.0.1 -> 3.0.2
Date: Wed, 19 Aug 2020 16:51:30 +0000
Message-ID: <95811.patch.237ee4212dc5@nixpkgs.nixlore.dev>
In-Reply-To: <95811@nixpkgs.nixlore.dev>
References: <95811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95811/commits/237ee4212dc560d01b854b12c28039b93edd9d9d
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wtf-peewee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wtf-peewee/default.nix b/pkgs/development/python-modules/wtf-peewee/default.nix
index dc0e47ff2dc3..69db4e50f675 100644
--- a/pkgs/development/python-modules/wtf-peewee/default.nix
+++ b/pkgs/development/python-modules/wtf-peewee/default.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "wtf-peewee";
-  version = "3.0.1";
+  version = "3.0.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4ac1b457f3255ee2d72915267884a16e5fb502e1e7bb793f2f1301c926e3599a";
+    sha256 = "03qs6np5s9r0nmsryfzll29ajcqk27b18kcbgd9plf80ys3nb6kd";
   };
 
   propagatedBuildInputs = [
