From: "Ethel Morgan" <eth@ethulhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reuse: 0.7.0 -> 0.10.1
Date: Sat, 23 May 2020 13:02:35 +0000
Message-ID: <88686.patch.4f12a3554fb0@nixpkgs.nixlore.dev>
In-Reply-To: <88686@nixpkgs.nixlore.dev>
References: <88686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88686/commits/4f12a3554fb06261d9aef880a9552de76d7a3fdd
X-GitHub-Login: ethulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/reuse/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/reuse/default.nix b/pkgs/tools/package-management/reuse/default.nix
index 13a3a85f082d..cdeead932a42 100644
--- a/pkgs/tools/package-management/reuse/default.nix
+++ b/pkgs/tools/package-management/reuse/default.nix
@@ -4,13 +4,13 @@ with python3Packages;
 
 buildPythonApplication rec {
   pname = "reuse";
-  version = "0.7.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "fsfe";
     repo = "reuse-tool";
     rev = "v${version}";
-    sha256 = "04i8zd66cs152h28k9085nqg937wp31pz2yqywaldx1gywijyd8h";
+    sha256 = "1g1hf19p8065h64hmyjg6bpv1g0in8093y6zkd8kxmv30nvmyq7q";
   };
 
   propagatedBuildInputs = [
@@ -21,6 +21,7 @@ buildPythonApplication rec {
     license-expression
     requests
     setuptools
+    setuptools_scm
   ];
 
   checkInputs = [ pytest ];
