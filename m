From: "ardishco" <109692107+ardishco-the-great@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goverlay: 0.7.1 -> 0.9.1
Date: Mon, 25 Sep 2023 13:50:22 +0000
Message-ID: <257264.patch.ad2ce53ec89c@nixpkgs.nixlore.dev>
In-Reply-To: <257264@nixpkgs.nixlore.dev>
References: <257264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257264/commits/ad2ce53ec89c786a64cef2cbc935282e148f4850
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/goverlay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/goverlay/default.nix b/pkgs/tools/graphics/goverlay/default.nix
index d4f88a770a01..fa0ead4e799d 100644
--- a/pkgs/tools/graphics/goverlay/default.nix
+++ b/pkgs/tools/graphics/goverlay/default.nix
@@ -38,13 +38,13 @@ let
   '';
 in stdenv.mkDerivation rec {
   pname = "goverlay";
-  version = "0.7.1";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "benjamimgois";
     repo = pname;
     rev = version;
-    sha256 = "sha256-oXkGrMHjs8uui0pzGYW8jnttet/5IX0r8eat0n5saFk=";
+    sha256 = "sha256-jLnWdywS398qu6lU0RMZ1cC3KM9dH9uWizuJZa7gahE";
   };
 
   outputs = [ "out" "man" ];
