From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wlc: remove pre-commit dependency
Date: Thu, 02 Dec 2021 22:53:08 +0000
Message-ID: <148353.patch.6b35a13f6e17@nixpkgs.nixlore.dev>
In-Reply-To: <148353@nixpkgs.nixlore.dev>
References: <148353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148353/commits/6b35a13f6e1701b413141ddf45c02517400f7678
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wlc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/wlc/default.nix b/pkgs/tools/misc/wlc/default.nix
index 979004e2fcad..2bac81fd3ca0 100644
--- a/pkgs/tools/misc/wlc/default.nix
+++ b/pkgs/tools/misc/wlc/default.nix
@@ -1,5 +1,4 @@
 { lib
-, pre-commit
 , python3
 }:
 
@@ -19,7 +18,6 @@ buildPythonPackage rec {
     python-dateutil
     requests
     pyxdg
-    pre-commit
     responses
     twine
   ];
