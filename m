From: "Ignacio Torres Masdeu" <i@itorres.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.secretstorage: 3.3.0 -> 3.3.1
Date: Tue, 02 Mar 2021 13:20:35 +0000
Message-ID: <114842.patch.88aeab1d2792@nixpkgs.nixlore.dev>
In-Reply-To: <114842@nixpkgs.nixlore.dev>
References: <114842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114842/commits/88aeab1d27920a9945870a37f96653887f247db1
X-GitHub-Login: itorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/secretstorage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
index 157876476761..5b7b7ea27972 100644
--- a/pkgs/development/python-modules/secretstorage/default.nix
+++ b/pkgs/development/python-modules/secretstorage/default.nix
@@ -2,14 +2,14 @@
 
 buildPythonPackage rec {
   pname = "secretstorage";
-  version = "3.3.0";
+  version = "3.3.1";
 
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     pname = "SecretStorage";
     inherit version;
-    sha256 = "1aj669d5s8pmr6y2d286fxd13apnxzw0ivd1dr6xdni9i3rdxkrh";
+    sha256 = "15ginv4gzxrx77n7517xnvf2jcpqc6ran12s951hc85zlr8nqrpx";
   };
 
   propagatedBuildInputs = [
