From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.44.5 -> 0.44.6.1
Date: Thu, 02 Feb 2023 21:44:54 +0000
Message-ID: <214266.patch.6e160cd8f311@nixpkgs.nixlore.dev>
In-Reply-To: <214266@nixpkgs.nixlore.dev>
References: <214266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214266/commits/6e160cd8f3112286495eadcc1feeed32c9f30872
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/metabase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
index 879f2fa7d192..2f40a67cf28e 100644
--- a/pkgs/servers/metabase/default.nix
+++ b/pkgs/servers/metabase/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "metabase";
-  version = "0.44.5";
+  version = "0.44.6.1";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    hash = "sha256-YFFUPWFVHrHpY/QT0IlJv5PGtms6RuE5Wp17CQNG/Aw=";
+    hash = "sha256-taRyZ4k8HWAKf6Xx/WQ0wTWUof3ugc60RnHMUTGdYSM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
