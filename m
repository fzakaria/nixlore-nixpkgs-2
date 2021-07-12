From: "Bhavit Sharma" <bhavit.sharma804@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq 0.2.2 -> 0.2.3
Date: Mon, 12 Jul 2021 21:25:09 +0000
Message-ID: <130049.patch.b6c1134f48c2@nixpkgs.nixlore.dev>
In-Reply-To: <130049@nixpkgs.nixlore.dev>
References: <130049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130049/commits/b6c1134f48c27d57ee85d0a730849b96e89b0237
X-GitHub-Login: bhavitsharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/logseq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index f281ab5a4cbb..c7b84c2f5ce6 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/logseq/logseq/releases/download/${version}/logseq-linux-x64-${version}.AppImage";
-    sha256 = "LTwgLG/jUVOSR29LkLJ9q5wpPMK78yFvGtglzMG0ZC0=";
+    sha256 = "sha256-LTwgLG/jUVOSR29LkLJ9q5wpPMK78yFvGtglzMG0ZC0=";
     name = "${pname}-${version}.AppImage";
   };
 
