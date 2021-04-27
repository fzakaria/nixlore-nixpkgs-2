From: "French-isotope" <83166352+French-isotope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Correcting username French-isotope
Date: Tue, 27 Apr 2021 14:04:13 +0000
Message-ID: <120871.patch.703cc6f7d0ec@nixpkgs.nixlore.dev>
In-Reply-To: <120871@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871/commits/703cc6f7d0ecee3c25d4ca75aea9187e6099d46a
X-GitHub-Login: French-isotope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fbtftp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fbtftp/default.nix b/pkgs/development/python-modules/fbtftp/default.nix
index 17e3fd3ed104..67c961595c62 100644
--- a/pkgs/development/python-modules/fbtftp/default.nix
+++ b/pkgs/development/python-modules/fbtftp/default.nix
@@ -14,6 +14,6 @@ buildPythonPackage rec {
     description = "Facebook's implementation of a dynamic TFTP server framework";
     homepage = "https://github.com/facebook/fbtftp";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ guibou french-isotope ];
+    maintainers = with lib.maintainers; [ guibou French-isotope ];
   };
 }
