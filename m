From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/66] python39Packages.statmake: add maintainers
Date: Sat, 29 Jan 2022 00:57:35 +0000
Message-ID: <157215.patch.d120f576060a@nixpkgs.nixlore.dev>
In-Reply-To: <157215@nixpkgs.nixlore.dev>
References: <157215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157215/commits/d120f576060a48538375268cc21996d052109271
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/statmake/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/statmake/default.nix b/pkgs/development/python-modules/statmake/default.nix
index 3cbedf8bf8c5..7de42d5bc945 100644
--- a/pkgs/development/python-modules/statmake/default.nix
+++ b/pkgs/development/python-modules/statmake/default.nix
@@ -53,5 +53,6 @@ buildPythonPackage rec {
     description = "Applies STAT information from a Stylespace to a variable font";
     homepage = "https://github.com/daltonmaag/statmake";
     license = licenses.mit;
+    maintainers = with maintainers; [ jtojnar ];
   };
 }
