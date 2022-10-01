From: "Curtis John" <crutonjohn@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update pkgs/applications/networking/cluster/kns/default.nix
Date: Sat, 01 Oct 2022 22:48:10 +0000
Message-ID: <193995.patch.3524002a194e@nixpkgs.nixlore.dev>
In-Reply-To: <193995@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995/commits/3524002a194e56ecc4b56c1b9044a171b5e6d461
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Manuel Mendez <708570+mmlb@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/kns/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
index 56479e4bb0a4..5643e4414cf9 100644
--- a/pkgs/applications/networking/cluster/kns/default.nix
+++ b/pkgs/applications/networking/cluster/kns/default.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "kns";
-  version = "unstable-2022-03-03";
+  version = "unstable-2022-04-25";
 
   src = fetchFromGitHub {
     owner = "blendle";
     repo = pname;
-    rev = "adddff3690d6bde62844e68e0edf304023927a9b";
-    sha256 = "sha256-zcJaH+Uyc/rCDRlQi+lSKaG7z4VWlNZ13klDnvL3Jgc=";
+    rev = "86502949c31432bd95895cfb26d1c5893c533d5c";
+    sha256 = "sha256-8AR/fEKPAfiKCZrp/AyJo3Ic8dH7SfncYZSdQA2GywQ=";
   };
 
   strictDeps = true;
