From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iaito: 5.7.0 -> 5.7.2
Date: Mon, 01 Aug 2022 15:15:57 +0000
Message-ID: <184576.patch.604f0a97da1a@nixpkgs.nixlore.dev>
In-Reply-To: <184576@nixpkgs.nixlore.dev>
References: <184576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184576/commits/604f0a97da1a2c6e7893c75f146f622dacab55eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/iaito/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
index e2a4d37a9779..e9a8d21d6428 100644
--- a/pkgs/tools/security/iaito/default.nix
+++ b/pkgs/tools/security/iaito/default.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "iaito";
-  version = "5.7.0";
+  version = "5.7.2";
 
   src = fetchFromGitHub {
     owner = "radareorg";
     repo = pname;
     rev = version;
     fetchSubmodules = true;
-    sha256 = "sha256-qEJTsS669eEwo2iiuybN72O5oopCaGEkju8+ekjw2zk=";
+    sha256 = "sha256-Pum0+QfTHwZ24XzbFARl77QIPqPhhEFF9VoZDRV0f24=";
   };
 
   nativeBuildInputs = [ pkg-config qttools wrapQtAppsHook zip ];
