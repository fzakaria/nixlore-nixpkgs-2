From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s2n-tls: 1.3.0 -> 1.3.1
Date: Wed, 16 Feb 2022 07:38:17 +0000
Message-ID: <160282.patch.17d1fd801ec2@nixpkgs.nixlore.dev>
In-Reply-To: <160282@nixpkgs.nixlore.dev>
References: <160282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160282/commits/17d1fd801ec28b93e033b646dd82e4571745f60f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68c5e1d45a8facdff98e2d9af78cbf59fafae61e)
---
 pkgs/development/libraries/s2n-tls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index 35a37fbddb86..fe44b4d6eff0 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-gd91thIcJO6Bhn1ENkW0k2iDzu1CvSYwWVv0VEM9umU=";
+    sha256 = "sha256-oKHU5Ln93VM3KaRolCRx/Nlm8UIaFcDLZNjUWCLNek0=";
   };
 
   nativeBuildInputs = [ cmake ];
