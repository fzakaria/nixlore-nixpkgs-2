From: "Liam Garriga" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Update pkgs/applications/video/miru/default.nix
Date: Sun, 18 Jun 2023 14:27:18 +0000
Message-ID: <238429.patch.6a2ab66a397d@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/6a2ab66a397de082c3f62e7570c06fa47e288f15
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/video/miru/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
index 3336415f87f2..a3318f56c586 100644
--- a/pkgs/applications/video/miru/default.nix
+++ b/pkgs/applications/video/miru/default.nix
@@ -15,7 +15,7 @@ appimageTools.wrapType2 rec {
 
   src = fetchurl {
     url = "${homepage}/releases/download/v${version}/${filename}";
-    inherit sha256;
+    hash = "0abc03c5a8cf9557309d054d2281b4267951f5d929c8ee11d4f015ed335ef2f2";
   };
 
   extraInstallCommands =
