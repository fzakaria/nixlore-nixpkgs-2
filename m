From: "Jonathan Ringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/system/logiops/default.nix
Date: Wed, 12 Jan 2022 22:28:06 +0000
Message-ID: <154813.patch.a087d563bc07@nixpkgs.nixlore.dev>
In-Reply-To: <154813@nixpkgs.nixlore.dev>
References: <154813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154813/commits/a087d563bc07a438a9f589cb8a9221d68929d91d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/tools/system/logiops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/logiops/default.nix b/pkgs/tools/system/logiops/default.nix
index acbc1a8c2889..3912eca29231 100644
--- a/pkgs/tools/system/logiops/default.nix
+++ b/pkgs/tools/system/logiops/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "An unofficial userspace driver for HID++ Logitech devices";
     homepage = "https://github.com/PixlOne/logiops";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ jonringer ];
   };
 }
