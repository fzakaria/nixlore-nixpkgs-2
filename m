From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: 3.23.0+200813 -> 4.3.13+200824
Date: Sun, 06 Sep 2020 23:03:16 +0000
Message-ID: <97313.patch.0e66e71009c1@nixpkgs.nixlore.dev>
In-Reply-To: <97313@nixpkgs.nixlore.dev>
References: <97313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97313/commits/0e66e71009c12b8489b2f0709f0b9fd4cd8431d2
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/limesurvey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/limesurvey/default.nix b/pkgs/servers/limesurvey/default.nix
index 5f5db310bf3f..2c4bd5afb12b 100644
--- a/pkgs/servers/limesurvey/default.nix
+++ b/pkgs/servers/limesurvey/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "limesurvey";
-  version = "3.23.0+200813";
+  version = "4.3.13+200824";
 
   src = fetchFromGitHub {
     owner = "LimeSurvey";
     repo = "LimeSurvey";
     rev = version;
-    sha256 = "0r260z40g6b2bsfzxgfwdffbs17bl784xsc67n7q8222rs601hxf";
+    sha256 = "012j83fn4ccafvm5ihj3d4cqqx5y9a17v6c90sn87w4s9cqz2ax9";
   };
 
   phpConfig = writeText "config.php" ''
