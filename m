From: "georgewhewell" <georgerw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipmicfg: update to 1.34.1
Date: Mon, 13 Mar 2023 10:27:01 +0000
Message-ID: <220971.patch.7a6a958bedfc@nixpkgs.nixlore.dev>
In-Reply-To: <220971@nixpkgs.nixlore.dev>
References: <220971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220971/commits/7a6a958bedfc73926e656b91b0a92c09cb35cc95
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ipmicfg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/ipmicfg/default.nix b/pkgs/applications/misc/ipmicfg/default.nix
index 074b7520f38c..47057b266d52 100644
--- a/pkgs/applications/misc/ipmicfg/default.nix
+++ b/pkgs/applications/misc/ipmicfg/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "ipmicfg";
-  version = "1.34.0";
-  buildVersion = "220906";
+  version = "1.34.1";
+  buildVersion = "221026";
 
   src = fetchzip {
     url = "https://www.supermicro.com/wftp/utility/IPMICFG/IPMICFG_${version}_build.${buildVersion}.zip";
-    sha256 = "ZumCXuR7M2Ep7maBOBFk0UsxyRo4fBkf+9AVmkz4AF0=";
+    sha256 = "sha256-Kj5nXiG5YoQPrvhrPOLC4I7hXINu8EM3oQN5Z5YhZi4=";
   };
 
   installPhase = ''
