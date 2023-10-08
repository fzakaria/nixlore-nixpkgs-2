From: "Michael Raitza" <spacefrogg-devel@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] goredo: 2.3.0 -> 2.4.0
Date: Sun, 08 Oct 2023 18:51:10 +0000
Message-ID: <259824.patch.5d94a9c49a48@nixpkgs.nixlore.dev>
In-Reply-To: <259824@nixpkgs.nixlore.dev>
References: <259824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259824/commits/5d94a9c49a48d8d937dc44dc779100eb6568360f
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goredo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
index 59fe1201ab8b..a81cb8ebd307 100644
--- a/pkgs/by-name/go/goredo/package.nix
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -9,11 +9,11 @@
 
 buildGoModule rec {
   pname = "goredo";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchurl {
     url = "http://www.goredo.cypherpunks.ru/download/${pname}-${version}.tar.zst";
-    hash = "sha256-i43ivJ2DOSebh7qRpYWTfTyQo/PFtzSXJciYbOy8e4s=";
+    hash = "sha256-oUC/N6NLEVBrFC3tSEsWEXUBl5oyZNmqRTFWFbgL+zg=";
   };
 
   patches = [ ./fix-tests.diff ];
