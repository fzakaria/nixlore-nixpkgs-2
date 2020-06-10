From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pulsectl: 20.4.3 -> 20.5.1
Date: Wed, 10 Jun 2020 00:49:40 +0000
Message-ID: <90001.patch.fd22419040e7@nixpkgs.nixlore.dev>
In-Reply-To: <90001@nixpkgs.nixlore.dev>
References: <90001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90001/commits/fd22419040e713f2db91a1994ae94f73bbd2d7b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulsectl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pulsectl/default.nix b/pkgs/development/python-modules/pulsectl/default.nix
index dec80abda151..e7d1a20c798c 100644
--- a/pkgs/development/python-modules/pulsectl/default.nix
+++ b/pkgs/development/python-modules/pulsectl/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "pulsectl";
-  version = "20.4.3";
+  version = "20.5.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1m5fz740r4rk2i8qsnblsn16hai7givqxbx21swhpflan1yzvzzm";
+    sha256 = "1nr2xq4as74vz9xhsgw0qg4hmc3q5y13ia16v1l68zaajzks1c1r";
   };
 
   patches = [
