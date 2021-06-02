From: "alyaeanyx" <alyaeanyx@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: 0.13.0 -> 0.13.1
Date: Wed, 02 Jun 2021 10:23:49 +0000
Message-ID: <125358.patch.b6acd3eacb09@nixpkgs.nixlore.dev>
In-Reply-To: <125358@nixpkgs.nixlore.dev>
References: <125358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125358/commits/b6acd3eacb09ffc3e72acbb2a165096709931c15
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/freetube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index df6cf6192003..66e7a00cd3f4 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "freetube";
-  version = "0.13.0";
+  version = "0.13.1";
 
   src = fetchurl {
     url = "https://github.com/FreeTubeApp/FreeTube/releases/download/v${version}-beta/freetube_${version}_amd64.AppImage";
-    sha256 = "sha256-CutTSpwb0G7FZgeKf/lvWHlhOn+X5AWLvPk0cpFQ1lk=";
+    sha256 = "DN78ASe29h7o6emCtN861arGqWKAWjjWKtsHs8jjROI=";
   };
 
   appimageContents = appimageTools.extractType2 {
