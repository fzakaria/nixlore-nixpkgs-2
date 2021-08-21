From: "Yves Hoppe" <info@yveshoppe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vivaldi: 4.1.2369.18-1 -> 4.1.2369.21-1
Date: Sat, 21 Aug 2021 18:14:30 +0000
Message-ID: <135097.patch.e4e725d796f1@nixpkgs.nixlore.dev>
In-Reply-To: <135097@nixpkgs.nixlore.dev>
References: <135097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135097/commits/e4e725d796f1f7fdc30683ace17cc7453cd7da38
X-GitHub-Login: yvesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index d13687386641..e4b9b5855dbe 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -18,11 +18,11 @@ let
   vivaldiName = if isSnapshot then "vivaldi-snapshot" else "vivaldi";
 in stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "4.1.2369.18-1";
+  version = "4.1.2369.21-1";
 
   src = fetchurl {
     url = "https://downloads.vivaldi.com/${branch}/vivaldi-${branch}_${version}_amd64.deb";
-    sha256 = "062zh7a4mr52h9m09dnqrdc48ajnkq887kcbcvzcd20wsnvivi48";
+    sha256 = "14650cf07f5ffc2402562dc8da5d965298f3b404827c9982b8585d336315060c";
   };
 
   unpackPhase = ''
