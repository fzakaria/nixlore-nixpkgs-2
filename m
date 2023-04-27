From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidplayfp: 2.4.1 -> 2.5.0a
Date: Thu, 27 Apr 2023 23:46:31 +0000
Message-ID: <228621.patch.ce6babce9047@nixpkgs.nixlore.dev>
In-Reply-To: <228621@nixpkgs.nixlore.dev>
References: <228621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228621/commits/ce6babce9047d77199ab1fc84ced98acc7a781a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sidplayfp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/sidplayfp/default.nix b/pkgs/applications/audio/sidplayfp/default.nix
index 02d17a4889ad..7148cbaab190 100644
--- a/pkgs/applications/audio/sidplayfp/default.nix
+++ b/pkgs/applications/audio/sidplayfp/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sidplayfp";
-  version = "2.4.1";
+  version = "2.5.0a";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "sidplayfp";
     rev = "v${version}";
-    sha256 = "sha256-15KG+LkPkCLFsnWHUAQpQbqol/izAn/HRinszVRB5Ao=";
+    sha256 = "sha256-sKjygZKmupnZjqYCzglSL5J8sH3mkoxAePTwx+lLrPA=";
   };
 
   nativeBuildInputs = [ autoreconfHook perl pkg-config ];
