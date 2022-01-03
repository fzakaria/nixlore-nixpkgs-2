From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/42] python3Packages.cle.binaries: fix sha256
Date: Mon, 03 Jan 2022 20:17:01 +0000
Message-ID: <153386.patch.7f93f86cb2ce@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/7f93f86cb2ce1252c0134470e1f06fd353416b51
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
index b6bfc86e2429..ab169d36a2a2 100644
--- a/pkgs/development/python-modules/cle/default.nix
+++ b/pkgs/development/python-modules/cle/default.nix
@@ -22,7 +22,7 @@ let
     owner = "angr";
     repo = "binaries";
     rev = "v${version}";
-    sha256 = "1qlrxfj1n34xvwkac6mbcc7zmixxbp34fj7lkf0fvp7zcz1rpla1";
+    sha256 = "sha256-aIXXvO+tNopOxrs1Fn71vojXiUS/W+/qe1aPU3Q2T7U=";
   };
 
 in
