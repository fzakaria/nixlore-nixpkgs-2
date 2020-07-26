From: =?utf-8?q?Holger_W=C3=BCnsche?= <holger.o.wuensche@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recommonmark: marked broken
Date: Sun, 26 Jul 2020 13:24:49 +0000
Message-ID: <93916.patch.14078bdbae56@nixpkgs.nixlore.dev>
In-Reply-To: <93916@nixpkgs.nixlore.dev>
References: <93916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93916/commits/14078bdbae56b575cf14d06b369bdca3534838e1
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work with sphinx 3.
---
 pkgs/development/python-modules/recommonmark/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/recommonmark/default.nix b/pkgs/development/python-modules/recommonmark/default.nix
index 26ba8a68d87a..c7d1c0969ca3 100644
--- a/pkgs/development/python-modules/recommonmark/default.nix
+++ b/pkgs/development/python-modules/recommonmark/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/rtfd/recommonmark";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fridh ];
+    broken = true; #broke until it works with sphinx 3
   };
 }
