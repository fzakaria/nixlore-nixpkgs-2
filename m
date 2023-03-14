From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python310Packages.sshfs: minor formatting changes
Date: Tue, 14 Mar 2023 09:21:54 +0000
Message-ID: <221138.patch.2c06e8ee8070@nixpkgs.nixlore.dev>
In-Reply-To: <221138@nixpkgs.nixlore.dev>
References: <221138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221138/commits/2c06e8ee807024ecc11b7347f22c0e71ee26e08b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshfs/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index ab9076a18fe8..09f56297835e 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -16,12 +16,18 @@ buildPythonPackage rec {
     hash = "sha256-syIVtAi7aPeVPJSKHdDJIArsYj0mtIAP104vR3Vb1UQ=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [ fsspec asyncssh bcrypt ];
+  propagatedBuildInputs = [
+    asyncssh
+    bcrypt
+    fsspec
+  ];
 
   meta = with lib; {
-    description = "SSH/SFTP implementation for fsspec ";
+    description = "SSH/SFTP implementation for fsspec";
     homepage = "https://pypi.org/project/sshfs/${version}";
     changelog = "https://github.com/fsspec/sshfs/releases/tag/${version}";
     license = licenses.asl20;
