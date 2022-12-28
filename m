From: "Timothy Sutton" <tim@synthist.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins 2.361.4 -> 2.375.1
Date: Wed, 28 Dec 2022 14:07:05 +0000
Message-ID: <208110.patch.fe4b57acf16f@nixpkgs.nixlore.dev>
In-Reply-To: <208110@nixpkgs.nixlore.dev>
References: <208110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208110/commits/fe4b57acf16f494b9208f231a59e38052e8a48e5
X-GitHub-Login: timsutton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.jenkins.io/changelog-stable/#2.375.1
---
 .../tools/continuous-integration/jenkins/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
index 2cc9e26d052e..a4c8ada18ac2 100644
--- a/pkgs/development/tools/continuous-integration/jenkins/default.nix
+++ b/pkgs/development/tools/continuous-integration/jenkins/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jenkins";
-  version = "2.361.4";
+  version = "2.375.1";
 
   src = fetchurl {
     url = "https://get.jenkins.io/war-stable/${version}/jenkins.war";
-    hash = "sha256-s4/iGK+1RHsMmm+jCNerdirFpY3YmqaLc1BnrWw3wXs=";
+    hash = "sha256-6Wrn9Z2KAJvb81UdXp+s2X/4ptQEx+okOO8meYjVNCc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
