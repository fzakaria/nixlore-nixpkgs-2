From: "Yves Hoppe" <info@yveshoppe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vivaldi: 4.1.2369.18-1 -> 4.1.2369.21-1
Date: Sat, 21 Aug 2021 18:14:31 +0000
Message-ID: <135097.patch.fda7abc33e44@nixpkgs.nixlore.dev>
In-Reply-To: <135097@nixpkgs.nixlore.dev>
References: <135097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135097/commits/fda7abc33e44c8ab7b3c6eac3fb4083085178162
X-GitHub-Login: yvesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index e4b9b5855dbe..6477f4fbe06e 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://downloads.vivaldi.com/${branch}/vivaldi-${branch}_${version}_amd64.deb";
-    sha256 = "14650cf07f5ffc2402562dc8da5d965298f3b404827c9982b8585d336315060c";
+    sha256 = "03062mik6paqp219jz420jsg762jjrfxmj1daq129z2zgzq0qr8l";
   };
 
   unpackPhase = ''
