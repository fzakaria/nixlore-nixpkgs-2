From: "Rasmus T. Bjerg" <rs.bjerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/tools/inputmethods/touchegg/default.nix
Date: Mon, 15 Mar 2021 09:42:52 +0000
Message-ID: <116393.patch.68a253d50fff@nixpkgs.nixlore.dev>
In-Reply-To: <116393@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393/commits/68a253d50fff9ed012926068e9ceed67e4a97697
X-GitHub-Login: Hvassaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/inputmethods/touchegg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/touchegg/default.nix b/pkgs/tools/inputmethods/touchegg/default.nix
index 002a370b028b..37e680213258 100644
--- a/pkgs/tools/inputmethods/touchegg/default.nix
+++ b/pkgs/tools/inputmethods/touchegg/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "JoseExposito";
     repo = pname;
-    rev = "f6c64bbd6d00564a980bf4379dcc1178de294c85";
+    rev = "v${version}";
     sha256 = "1v1sskyxmvbc6j4l31zbabiklfmy2pm77bn0z0baj1dl3wy7xcj2";
   };
 
