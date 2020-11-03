From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: 3002 -> 3002.1
Date: Tue, 03 Nov 2020 18:06:12 +0000
Message-ID: <102643.patch.a6540325f465@nixpkgs.nixlore.dev>
In-Reply-To: <102643@nixpkgs.nixlore.dev>
References: <102643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102643/commits/a6540325f465be9cc7ac5ae2dc3bcdd73dfcfd87
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2020-16846, CVE-2020-17490, CVE-2020-25592
---
 pkgs/tools/admin/salt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index 3796ec31d6a4..b66911c9325b 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -7,11 +7,11 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "salt";
-  version = "3002";
+  version = "3002.1";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "tiLJ3p/eVx25a/1lmhg76lU90m5xyshWWTh+k3IhquY=";
+    sha256 = "0pp7qcfwsvg4419hzfka1180pw3saa9mrhl0z9951zn9fw2nllsc";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
