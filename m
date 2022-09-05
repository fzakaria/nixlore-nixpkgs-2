From: "Valentin Bruch" <software@vbruch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beamerpresenter: 0.2.2 -> 0.2.3
Date: Mon, 05 Sep 2022 23:39:23 +0000
Message-ID: <189931.patch.1717df913447@nixpkgs.nixlore.dev>
In-Reply-To: <189931@nixpkgs.nixlore.dev>
References: <189931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189931/commits/1717df9134474b3773c9653914e318b99a407d13
X-GitHub-Login: stiglers-eponym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.2.2 fails to build. This should be fixed in 0.2.3.
For more changes see CHANGELOG.md on
https://github.com/stiglers-eponym/BeamerPresenter
---
 pkgs/applications/office/beamerpresenter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
index c716323d4fcc..ec09f952de49 100644
--- a/pkgs/applications/office/beamerpresenter/default.nix
+++ b/pkgs/applications/office/beamerpresenter/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "beamerpresenter";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "stiglers-eponym";
     repo = "BeamerPresenter";
     rev = "v${version}";
-    sha256 = "16v263nnnipih3lxg95rmwz0ihnvpl4n1wlj9r6zavnspzlp9dvb";
+    sha256 = "1n9d0i0j67ymnghn8zkqf52c88zby6rqin8aicbw8cpn35fqf5a6";
   };
 
   nativeBuildInputs = [
