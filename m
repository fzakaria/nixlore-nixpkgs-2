From: =?utf-8?q?Adrian_Lucr=C3=A8ce_C=C3=A9leste?= <adrian.lucrece.celeste@ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: 2.303.1 -> 2.303.3
Date: Tue, 04 Jan 2022 19:43:37 +0000
Message-ID: <153509.patch.cd600aa48fb1@nixpkgs.nixlore.dev>
In-Reply-To: <153509@nixpkgs.nixlore.dev>
References: <153509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153509/commits/cd600aa48fb166bba332f1e478cde5b6273dd6cf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c5996d1e6cebd3d15d0639994cce177459747a7)
---
 .../tools/continuous-integration/jenkins/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
index a7d9aeda000b..0b113a6fe8ca 100644
--- a/pkgs/development/tools/continuous-integration/jenkins/default.nix
+++ b/pkgs/development/tools/continuous-integration/jenkins/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jenkins";
-  version = "2.303.1";
+  version = "2.303.3";
 
   src = fetchurl {
     url = "http://mirrors.jenkins.io/war-stable/${version}/jenkins.war";
-    sha256 = "0rf06axz1hxssg942w2g66avak30jy6rfdwxynhriqv3vrf17bja";
+    sha256 = "8a6ae7367755b3f31a050faa945f7a3991abdb43d941c7294cac890c1e2779d8";
   };
 
   nativeBuildInputs = [ makeWrapper ];
