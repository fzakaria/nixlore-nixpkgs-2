From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] metabase: 0.41.5 -> 0.42.0
Date: Sat, 12 Feb 2022 11:45:54 +0000
Message-ID: <159518.patch.133992e7485a@nixpkgs.nixlore.dev>
In-Reply-To: <159518@nixpkgs.nixlore.dev>
References: <159518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159518/commits/133992e7485ad3131799cfd6f65c77880001e475
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 990ef950e6bd..186dd175a62e 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.41.5";
+  version = "0.42.0";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    sha256 = "sha256-DH1xy1cTVDNNXyOIaayGHzOi4g0ZukNFFbZjufY+XLk=";
+    sha256 = "sha256-OSyRpjJW34Ltq2whGpTq48Oa4Mp/BCs/T9f9Ft7uNOE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
