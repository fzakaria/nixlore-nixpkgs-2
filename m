From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.baselines: move `tensorflow` to `buildInputs`
Date: Mon, 31 Jan 2022 23:57:02 +0000
Message-ID: <157611.patch.912eb47b0585@nixpkgs.nixlore.dev>
In-Reply-To: <157611@nixpkgs.nixlore.dev>
References: <157611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157611/commits/912eb47b058527b597bc89694db4577721c4b008
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baselines/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/baselines/default.nix b/pkgs/development/python-modules/baselines/default.nix
index 66972dc8b239..9153a08fb6df 100644
--- a/pkgs/development/python-modules/baselines/default.nix
+++ b/pkgs/development/python-modules/baselines/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage {
     sha256 = "0j2ck7rsrcyny9qbmrw9aqvzfhv70nbign8iva2dsisa2x24gbcl";
   };
 
+  buildInputs = [ tensorflow ];
+
   propagatedBuildInputs = [
     gym
     scipy
@@ -37,7 +39,6 @@ buildPythonPackage {
     progressbar2
     mpi4py
     cloudpickle
-    tensorflow
     click
   ];
 
