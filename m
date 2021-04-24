From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdftk: mark unbroken on darwin
Date: Sat, 24 Apr 2021 18:20:58 +0000
Message-ID: <120558.patch.2cc7846adf00@nixpkgs.nixlore.dev>
In-Reply-To: <120558@nixpkgs.nixlore.dev>
References: <120558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120558/commits/2cc7846adf0031a9e8e24a44b677fd4b67996e0a
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/pdftk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/typesetting/pdftk/default.nix b/pkgs/tools/typesetting/pdftk/default.nix
index f90d1d4a7ed1..c1f04616729c 100644
--- a/pkgs/tools/typesetting/pdftk/default.nix
+++ b/pkgs/tools/typesetting/pdftk/default.nix
@@ -91,6 +91,5 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ raskin averelld ];
     platforms = platforms.unix;
-    broken = stdenv.isDarwin;
   };
 }
