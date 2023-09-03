From: "Ivan Necas" <necasik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gremlin-console: 3.6.4 -> 3.7.0
Date: Sun, 03 Sep 2023 20:46:23 +0000
Message-ID: <253178.patch.7e46f059b695@nixpkgs.nixlore.dev>
In-Reply-To: <253178@nixpkgs.nixlore.dev>
References: <253178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253178/commits/7e46f059b695d59b564a998b2e3955a29b94722a
X-GitHub-Login: iNecas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gremlin-console/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gremlin-console/default.nix b/pkgs/applications/misc/gremlin-console/default.nix
index 709393f3051e4..2d557f81c77ba 100644
--- a/pkgs/applications/misc/gremlin-console/default.nix
+++ b/pkgs/applications/misc/gremlin-console/default.nix
@@ -2,10 +2,10 @@
 
 stdenv.mkDerivation rec {
   pname = "gremlin-console";
-  version = "3.6.4";
+  version = "3.7.0";
   src = fetchzip {
     url = "https://downloads.apache.org/tinkerpop/${version}/apache-tinkerpop-gremlin-console-${version}-bin.zip";
-    sha256 = "sha256-3fZA0U7dobr4Zsudin9OmwcYUw8gdltUWFTVe2l8ILw=";
+    sha256 = "sha256-trdxRqQ/S7b02CPX/iZj/lDSNEtS9HqVYd77bHduOKo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
