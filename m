From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glasgow: unstable-2020-06-29 -> unstable-2021-01-09
Date: Sat, 06 Feb 2021 21:08:01 +0000
Message-ID: <112210.patch.6217e75bc29f@nixpkgs.nixlore.dev>
In-Reply-To: <112210@nixpkgs.nixlore.dev>
References: <112210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112210/commits/6217e75bc29fe39cb0f903420d01e72ed43aa475
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glasgow/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/glasgow/default.nix b/pkgs/development/python-modules/glasgow/default.nix
index 8a63f78728e2..affb50ccff6c 100644
--- a/pkgs/development/python-modules/glasgow/default.nix
+++ b/pkgs/development/python-modules/glasgow/default.nix
@@ -18,15 +18,15 @@
 
 buildPythonPackage rec {
   pname = "glasgow";
-  version = "unstable-2020-06-29";
+  version = "unstable-2021-01-09";
   # python software/setup.py --version
-  realVersion = "0.1.dev1352+g${lib.substring 0 7 src.rev}";
+  realVersion = "0.1.dev1654+g${lib.substring 0 7 src.rev}";
 
   src = fetchFromGitHub {
     owner = "GlasgowEmbedded";
     repo = "glasgow";
-    rev = "f885790d7927b893e631c33744622d6ebc18b5e3";
-    sha256 = "sha256-fSorSEa5K09aPEOk4XPWOFRxYl1KGVy29jOBqIvs2hk=";
+    rev = "b1985b3c46b7aebc426f70ca22c5f1e05376238b";
+    sha256 = "sha256-rHz8jbAn8N6xFxDcVu6cEtcvvA8/lKrmcMrITdcApXI=";
   };
 
   nativeBuildInputs = [ setuptools_scm sdcc ];
