From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] SDL2: remove superherointj as maintainer
Date: Thu, 30 Mar 2023 14:02:07 +0000
Message-ID: <223914.patch.20c9e1965ad6@nixpkgs.nixlore.dev>
In-Reply-To: <223914@nixpkgs.nixlore.dev>
References: <223914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223914/commits/20c9e1965ad6c08784ad40390f76a5bd049bae55
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 091052fe224f..681dd6515cd1 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -170,6 +170,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.libsdl.org/";
     license = licenses.zlib;
     platforms = platforms.all;
-    maintainers = with maintainers; [ cpages superherointj ];
+    maintainers = with maintainers; [ cpages ];
   };
 }
