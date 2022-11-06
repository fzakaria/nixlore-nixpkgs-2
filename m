From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] portfolio: set mainProgram to the binary
Date: Sun, 06 Nov 2022 20:52:12 +0000
Message-ID: <199904.patch.a313bf270851@nixpkgs.nixlore.dev>
In-Reply-To: <199904@nixpkgs.nixlore.dev>
References: <199904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199904/commits/a313bf270851c3885c0102af644ab698da18a0f2
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this make nix run functional
---
 pkgs/applications/office/portfolio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/portfolio/default.nix b/pkgs/applications/office/portfolio/default.nix
index 7d6466358582..7703fa095cda 100644
--- a/pkgs/applications/office/portfolio/default.nix
+++ b/pkgs/applications/office/portfolio/default.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.epl10;
     maintainers = with maintainers; [ elohmeier oyren shawn8901 ];
+    mainProgram = "portfolio";
     platforms = [ "x86_64-linux" ];
   };
 }
