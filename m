From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dynamips: add meta.mainProgram
Date: Thu, 21 Sep 2023 09:29:32 +0000
Message-ID: <256464.patch.fbcab1b35b58@nixpkgs.nixlore.dev>
In-Reply-To: <256464@nixpkgs.nixlore.dev>
References: <256464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256464/commits/fbcab1b35b581669df87d3499ad6882bd6edc66e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/dynamips/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/dynamips/default.nix b/pkgs/applications/emulators/dynamips/default.nix
index a1316a85ab4b..2c529af3a80f 100644
--- a/pkgs/applications/emulators/dynamips/default.nix
+++ b/pkgs/applications/emulators/dynamips/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
       routers.
     '';
     license = licenses.gpl2Plus;
+    mainProgram = "dynamips";
     maintainers = with maintainers; [ primeos ];
     platforms = platforms.linux ++ platforms.darwin;
   };
