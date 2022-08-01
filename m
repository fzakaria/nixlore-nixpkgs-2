From: "derBobo" <35769017+derBobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] limesurvey: 3.27.22+220125 -> 5.3.27+220725
Date: Mon, 01 Aug 2022 08:54:53 +0000
Message-ID: <184516.patch.2544c5592e07@nixpkgs.nixlore.dev>
In-Reply-To: <184516@nixpkgs.nixlore.dev>
References: <184516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184516/commits/2544c5592e075ecfce3e318615cca0684e2c251d
X-GitHub-Login: derBobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/limesurvey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/limesurvey/default.nix b/pkgs/servers/limesurvey/default.nix
index d74e1a0fab64..aacb974919ce 100644
--- a/pkgs/servers/limesurvey/default.nix
+++ b/pkgs/servers/limesurvey/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "limesurvey";
-  version = "3.27.33+220125";
+  version = "5.3.27+220725";
 
   src = fetchFromGitHub {
     owner = "LimeSurvey";
     repo = "LimeSurvey";
     rev = version;
-    sha256 = "sha256-iwTsn+glh8fwt1IaH9iDKDhEAnx1s1zvv1dmsdzUk8g=";
+    sha256 = "sha256-Wotvo3QDqPq0LSTgLcFvVkGokWQ9yNj26KjN7gR/eio=";
   };
 
   phpConfig = writeText "config.php" ''
