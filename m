From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] remove depsBuildBuild attr from syndom
Date: Sun, 19 Feb 2023 01:54:45 +0000
Message-ID: <217060.patch.b2791a051d1a@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060/commits/b2791a051d1a960961c9717d84e89fd22f72df24
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syndom/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
index 1d0b513be626..66a3fa233c0d 100644
--- a/pkgs/development/python-modules/syndom/default.nix
+++ b/pkgs/development/python-modules/syndom/default.nix
@@ -27,10 +27,6 @@ buildPythonPackage rec {
   # Python 2.x is not supported.
   disabled = !isPy3k;
 
-  depsBuildBuild = [
-    pkg-config
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
