From: "Michael Raitza" <spacefrogg-devel@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] goredo: 2.1.0 -> 2.2.0
Date: Sun, 08 Oct 2023 18:51:08 +0000
Message-ID: <259824.patch.816cb8c50b8c@nixpkgs.nixlore.dev>
In-Reply-To: <259824@nixpkgs.nixlore.dev>
References: <259824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259824/commits/816cb8c50b8ccba83d7edde0511123a1d76c2fe4
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goredo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goredo/package.nix b/pkgs/by-name/go/goredo/package.nix
index 41048f0dd142..6f6e77b2b986 100644
--- a/pkgs/by-name/go/goredo/package.nix
+++ b/pkgs/by-name/go/goredo/package.nix
@@ -9,11 +9,11 @@
 
 buildGoModule rec {
   pname = "goredo";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchurl {
     url = "http://www.goredo.cypherpunks.ru/download/${pname}-${version}.tar.zst";
-    hash = "sha256-ithb4giKOA0egl3Cuz8Jz03BwJ7TSWun8O8oYVrrETc=";
+    hash = "sha256-ifGcUt13hrQSShYbGAdCag3BPPLXMFU5V947zyUtmC8=";
   };
 
   patches = [ ./fix-tests.diff ];
