From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.file-read-backwards: 2.0.0 -> 3.0.0
Date: Sat, 08 Apr 2023 03:35:55 +0000
Message-ID: <225254.patch.e3d10e25e7fb@nixpkgs.nixlore.dev>
In-Reply-To: <225254@nixpkgs.nixlore.dev>
References: <225254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225254/commits/e3d10e25e7fb794cf8db65fe1ae9de06b4796c93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/file-read-backwards/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/file-read-backwards/default.nix b/pkgs/development/python-modules/file-read-backwards/default.nix
index 6b39bda1e522..f83963e1e5ae 100644
--- a/pkgs/development/python-modules/file-read-backwards/default.nix
+++ b/pkgs/development/python-modules/file-read-backwards/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "file-read-backwards";
-  version = "2.0.0";
+  version = "3.0.0";
 
   src = fetchPypi {
     pname = "file_read_backwards";
     inherit version;
-    sha256 = "fd50d9089b412147ea3c6027e2ad905f977002db2918cf315d64eed23d6d6eb8";
+    sha256 = "sha256-USw+U0BDUnqPrioLcVGqJV8towPnf9QPfc9CoeCRzCY=";
   };
 
   nativeCheckInputs = [ mock ];
