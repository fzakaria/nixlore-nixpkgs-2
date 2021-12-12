From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.sarge: 0.1.7 -> 0.1.7.post1
Date: Sun, 12 Dec 2021 01:52:02 +0000
Message-ID: <150355.patch.6394c27f9b77@nixpkgs.nixlore.dev>
In-Reply-To: <150355@nixpkgs.nixlore.dev>
References: <150355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150355/commits/6394c27f9b770764b94bb860c99a4ce3c3c0cd79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sarge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sarge/default.nix b/pkgs/development/python-modules/sarge/default.nix
index d97f67488e61..808886e97d39 100644
--- a/pkgs/development/python-modules/sarge/default.nix
+++ b/pkgs/development/python-modules/sarge/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "sarge";
-  version = "0.1.7";
+  version = "0.1.7.post1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "3b810d396a75a5a2805272f64f4316f6dcc086e0a744b042cdb0effc85c0f21b";
+    sha256 = "64ff42ae6ef90acbded6318ed440ed63b31a669302fb60cf41265debea282a3d";
   };
 
   # No tests in PyPI tarball
