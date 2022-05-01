From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.flake8-debugger: 4.0.0 -> 4.1.2
Date: Sun, 01 May 2022 03:00:52 +0000
Message-ID: <171088.patch.ced8363582fb@nixpkgs.nixlore.dev>
In-Reply-To: <171088@nixpkgs.nixlore.dev>
References: <171088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171088/commits/ced8363582fbfaa83bf2e75583cbea9ce7f9a1a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-debugger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-debugger/default.nix b/pkgs/development/python-modules/flake8-debugger/default.nix
index 67f4ea529f10..41f97be88787 100644
--- a/pkgs/development/python-modules/flake8-debugger/default.nix
+++ b/pkgs/development/python-modules/flake8-debugger/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "flake8-debugger";
-  version = "4.0.0";
+  version = "4.1.2";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e43dc777f7db1481db473210101ec2df2bd39a45b149d7218a618e954177eda6";
+    sha256 = "sha256-UrACVglB422b+Ab8olI9x/uFYKKV1fGm4VrC3tenOEA=";
   };
 
   propagatedBuildInputs = [ flake8 pycodestyle six ];
