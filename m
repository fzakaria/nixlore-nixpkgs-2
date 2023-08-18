From: "Alexander Brandes" <mc.cache@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: update meta.homepage Update the Jenkins homepage URL from a redirect to the target location.
Date: Fri, 18 Aug 2023 06:45:48 +0000
Message-ID: <249885.patch.14432247f03e@nixpkgs.nixlore.dev>
In-Reply-To: <249885@nixpkgs.nixlore.dev>
References: <249885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249885/commits/14432247f03e8968e26c5025d14b59e40fc3e593
X-GitHub-Login: NotMyFault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/jenkins/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
index 18ae7591a7c5..0dedbaf3f6f0 100644
--- a/pkgs/development/tools/continuous-integration/jenkins/default.nix
+++ b/pkgs/development/tools/continuous-integration/jenkins/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "An extendable open source continuous integration server";
-    homepage = "https://jenkins-ci.org";
+    homepage = "https://jenkins.io/";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.mit;
     maintainers = with maintainers; [ coconnor earldouglas nequissimus ajs124 ];
