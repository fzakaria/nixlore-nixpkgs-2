From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] fixup! python3Packages.pymagnitude-lite: init at 0.1.143
Date: Mon, 10 Oct 2022 19:43:43 +0000
Message-ID: <195402.patch.838c439ccdab@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/838c439ccdab2df7781dead9afc84baa74ab3046
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymagnitude-lite/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymagnitude-lite/default.nix b/pkgs/development/python-modules/pymagnitude-lite/default.nix
index 956cea2bf339..8ead43f36af4 100644
--- a/pkgs/development/python-modules/pymagnitude-lite/default.nix
+++ b/pkgs/development/python-modules/pymagnitude-lite/default.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , fetchFromGitHub
 , unittestCheckHook
-, pybind11
 , lib
 , numpy
 , lz4
@@ -11,10 +10,10 @@
   pname = "pymagnitude-lite";
   version = "0.1.143";
   src = fetchFromGitHub {
-    owner = "neumi";
+    owner = "neuml";
     repo = "magnitude";
     rev = "${version}";
-    hash = "";
+    hash = "sha256-R1xIwNWACZS1/4Ze+iwm+F+ysgSxc9cp+MbpMHe4bpM=";
   };
 
   propagatedBuildInputs = [ numpy lz4 xxhash fasteners ];
