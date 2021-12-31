From: "Serge K" <newkozlukov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] opensfm: refactor platforms linux+darwin=unix
Date: Fri, 31 Dec 2021 15:49:48 +0000
Message-ID: <152957.patch.0413935e3ebd@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957/commits/0413935e3ebde083072fb0ac45f66cf7ac740be3
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/opensfm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index e335b3dbc19b..114709a71340 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -123,6 +123,6 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     description = "Open source Structure-from-Motion pipeline from Mapillary";
     homepage = "https://opensfm.org/";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.unix;
   };
 }
