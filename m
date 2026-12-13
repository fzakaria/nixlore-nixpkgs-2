From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-rime: 0-unstable-2026-11-29 -> 0-unstable-2026-12-13
Date: Sun, 13 Dec 2026 12:03:36 +0000
Message-ID: <601815.patch.be23f536ffaf@nixpkgs.nixlore.dev>
In-Reply-To: <601815@nixpkgs.nixlore.dev>
References: <601815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601815/commits/be23f536ffaf058bee4b6c0e39f83247998cdb1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213120336.fX2iKz9ouHiCb-66NZxHfiBzg9U6PeCXOcQMwxuHl08@z>

---
 pkgs/by-name/oh/oh-my-rime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
index 868478e8e584..24d7f04234dc 100644
--- a/pkgs/by-name/oh/oh-my-rime/package.nix
+++ b/pkgs/by-name/oh/oh-my-rime/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "oh-my-rime";
-  version = "0-unstable-2026-11-29";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "Mintimate";
     repo = "oh-my-rime";
-    rev = "f71b73bf45473920250de715b2d082eca554c7ec";
-    hash = "sha256-mZifGT+UM2x6+TqsRFSLPPDSCNWh3wQU3FRRtH+d/kQ=";
+    rev = "20ec4fd92763810ded748cc2a0d1af6bb4b77c2a";
+    hash = "sha256-+eDPlzHTrg0V788TRst7ySscQ3klMiM6g6fyWE9filE=";
   };
 
   installPhase = # bash
