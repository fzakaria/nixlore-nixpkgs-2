From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tclx: add fgaz to maintainers
Date: Thu, 04 May 2023 21:06:52 +0000
Message-ID: <229974.patch.96c1b380e28d@nixpkgs.nixlore.dev>
In-Reply-To: <229974@nixpkgs.nixlore.dev>
References: <229974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229974/commits/96c1b380e28d7377d8b99f898ebf4ec43744892d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tclx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tclx/default.nix b/pkgs/development/libraries/tclx/default.nix
index 829015e8ebba..1207c0d51004 100644
--- a/pkgs/development/libraries/tclx/default.nix
+++ b/pkgs/development/libraries/tclx/default.nix
@@ -20,6 +20,6 @@ tcl.mkTclDerivation rec {
     homepage = "https://tclx.sourceforge.net/";
     description = "Tcl extensions";
     license = lib.licenses.tcltk;
-    maintainers = with lib.maintainers; [ kovirobi ];
+    maintainers = with lib.maintainers; [ kovirobi fgaz ];
   };
 }
