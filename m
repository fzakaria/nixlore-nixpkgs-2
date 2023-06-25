From: "Sergey Kazenyuk" <kazenyuk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.inputstream-adaptive: 20.3.8 -> 20.3.9
Date: Sun, 25 Jun 2023 02:56:18 +0000
Message-ID: <239676.patch.565df52dd945@nixpkgs.nixlore.dev>
In-Reply-To: <239676@nixpkgs.nixlore.dev>
References: <239676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239676/commits/565df52dd94525f973acc614c5a5e9858798c128
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/inputstream-adaptive/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
index 2d23f7b294d6..1e8e2ae2f4d4 100644
--- a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
+++ b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
@@ -10,13 +10,13 @@ in
 buildKodiBinaryAddon rec {
   pname = "inputstream-adaptive";
   namespace = "inputstream.adaptive";
-  version = "20.3.8";
+  version = "20.3.9";
 
   src = fetchFromGitHub {
     owner = "xbmc";
     repo = "inputstream.adaptive";
     rev = "${version}-${rel}";
-    sha256 = "sha256-Sv5poUW/W0sTJft+peOlRAe3Qtst7UbCTW4WgNP/bpI=";
+    sha256 = "sha256-Z5p/lw7qg6aacJ0eSqswaiwTOsUmuDbNlRRs51LdjRw=";
   };
 
   extraCMakeFlags = [
