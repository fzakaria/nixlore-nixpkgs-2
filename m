From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] shiboken2: unmark broken for Python 3.10
Date: Mon, 20 Jun 2022 11:38:45 +0000
Message-ID: <178318.patch.1730a1e637a8@nixpkgs.nixlore.dev>
In-Reply-To: <178318@nixpkgs.nixlore.dev>
References: <178318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178318/commits/1730a1e637a88a810ea36c49ddc07390c6785827
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index 2a7e7613dfb8..11461a9545cd 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation {
     license = with licenses; [ gpl2 lgpl21 ];
     homepage = "https://wiki.qt.io/Qt_for_Python";
     maintainers = with maintainers; [ gebner ];
-    broken = stdenv.isDarwin || python.isPy310;
+    broken = stdenv.isDarwin;
   };
 }
