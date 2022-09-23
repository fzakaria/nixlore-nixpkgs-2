From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmex: mark broken
Date: Fri, 23 Sep 2022 13:15:43 +0000
Message-ID: <192613.patch.f681d147223f@nixpkgs.nixlore.dev>
In-Reply-To: <192613@nixpkgs.nixlore.dev>
References: <192613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192613/commits/f681d147223f2e40d75955657742cac65dc67b57
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mmex/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/mmex/default.nix b/pkgs/applications/office/mmex/default.nix
index c5a4e93de785..14b97a0b7adb 100644
--- a/pkgs/applications/office/mmex/default.nix
+++ b/pkgs/applications/office/mmex/default.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [viric];
     platforms = with lib.platforms; linux;
+    broken = true; # at 2022-11-23
   };
 }
